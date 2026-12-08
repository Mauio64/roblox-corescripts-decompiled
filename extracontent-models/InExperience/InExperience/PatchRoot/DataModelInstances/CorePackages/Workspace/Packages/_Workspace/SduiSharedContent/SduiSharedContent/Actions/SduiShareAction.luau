local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local parent = script:FindFirstAncestor("SduiSharedContent").Parent

local DiscoveryAnalytics = require(parent.DiscoveryAnalytics)

local ExternalContentSharingProtocol = require(parent.ExternalContentSharingProtocol)
local default = ExternalContentSharingProtocol.ExternalContentSharingProtocol.default
local Foundation = require(parent.Foundation)
local HttpRequest = require(parent.HttpRequest)
local Promise = require(parent.Promise)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local UrlBuilder = require(parent.UrlBuilder)

local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore
local requestTemplateImage = SduiSharedUtilities.requestTemplateImage
local isImageShareInProgress = SduiSharedUtilities.isImageShareInProgress
local UrlBase = UrlBuilder.UrlBase
local urlBuilder = UrlBuilder.UrlBuilder

local gameCopyExperienceLink = DiscoveryAnalytics.Events.gameCopyExperienceLink
local gameShareExperienceLink = DiscoveryAnalytics.Events.gameShareExperienceLink

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppAddUniverseIdToEngagementEvents = SharedFlags.FFlagLuaAppAddUniverseIdToEngagementEvents
local SharedFlags2 = require(parent.SharedFlags)
local FFlagSduiImageShare = SharedFlags2.FFlagSduiImageShare

local function isDesktopPlatform(): boolean -- 2 equivalent calls inferred from this helper
	local platform = UserInputService:GetPlatform()
	return platform == Enum.Platform.Windows or platform == Enum.Platform.OSX or platform == Enum.Platform.UWP
end

local function logExperienceDetailsShareAnalytics(placeId: string, ctx: string, linkId: string?, stamp: string?, targetId: string?)
	local localPlayer = Players.LocalPlayer

	if not localPlayer then
		return
	end

	local userId = tostring(localPlayer.UserId)

	if isDesktopPlatform() then -- inferred equivalent call
		if not FFlagLuaAppAddUniverseIdToEngagementEvents then
			targetId = nil
		end

		gameCopyExperienceLink({
			ctx = ctx,
			uid = userId,
			placeId = placeId,
			stamp = stamp,
			targetId = targetId
		}, ctx)
	else
		local v = {
			ctx = ctx,
			uid = userId,
			placeId = placeId,
			shortShareLinkFailed = linkId == nil,
			shareToAppsflyer = true,
			stamp = stamp,
			linkId = linkId,
			targetId = nil
		}

		if not FFlagLuaAppAddUniverseIdToEngagementEvents then
			targetId = nil
		end

		v.targetId = targetId
		gameShareExperienceLink(v, ctx)
	end
end

local function fetchLandingPageShareUrl(linkType: string, linkData)
	local v = urlBuilder.new({ base = UrlBase.APIS, path = "deeplinks/v2/get-or-create-static" })()

	local page = linkData.page

	if type(page) ~= "string" or page == "" then
		return Promise.reject(`Missing page in linkData (linkType={linkType})`)
	end

	local jsonEncode = HttpService:JSONEncode({
		linkType = 9,
		targetId = page,
		customData = HttpService:JSONEncode(linkData)
	})

	return HttpRequest.config({
		requestFunction = function(p: string, p2: string, p3)
			return HttpRequest.requestFunctions.RequestInternal(p, p2, p3)
		end
	})(v, "POST", { postBody = jsonEncode }):andThen(function(p)
		local responseBody = p.responseBody or p.result

		if responseBody and typeof(responseBody.link) == "string" then
			return responseBody.link
		end

		error("Share link response missing link")
	end)
end

local function fetchShareLinkId(linkType: string, p)
	local v = urlBuilder.new({ base = UrlBase.APIS, path = "sharelinks/v1/get-or-create-link" })()

	local jsonEncode = HttpService:JSONEncode({
		linkType = linkType,
		data = HttpService:JSONEncode(p)
	})

	return HttpRequest.config({
		requestFunction = function(p2: string, p3: string, p4)
			return HttpRequest.requestFunctions.RequestInternal(p2, p3, p4)
		end
	})(v, "POST", { postBody = jsonEncode }):andThen(function(p2)
		local responseBody = p2.responseBody or p2.result

		if responseBody and responseBody.linkId then
			return responseBody.linkId
		end

		error("Share link response missing linkId")
	end)
end

local function fetchShortShareUrl(linkType: string, linkData, callback) -- 1 equivalent call inferred from this helper
	return fetchShareLinkId(linkType, linkData):andThen(function(linkId: string)
		local unixTimestampMillis = tostring(DateTime.now().UnixTimestampMillis)

		if callback then
			callback(linkId, unixTimestampMillis)
		end

		return urlBuilder.sharelinks.shortUrl({
			linkId = linkId,
			type = linkType,
			stamp = unixTimestampMillis
		})
	end)
end

local function resolveShareUrl(data)
	local linkType = data.linkType

	if linkType == nil then
		return Promise.resolve(data.url)
	end

	local linkData = data.linkData

	if linkData == nil then
		return Promise.reject(`Missing linkData in ShareLinkFetchData (linkType={linkType})`)
	end

	if linkType == "LandingPage" then
		return fetchLandingPageShareUrl("LandingPage", linkData)
	end

	return fetchShortShareUrl(linkType, linkData)
end

local function reportShareFailure(p, p2: string?, p3)
	p3.dependencies.logger.reportError(
		SduiErrorType.FailedToExecuteAction,
		{ name = SduiActionType.Share, message = tostring(p) },
		p3.appPage
	)

	if p2 then
		local formatted = p3.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong")
		getSduiPageEntrySnackbarStore().show(p2, {
			title = formatted,
			icon = Foundation.Enums.IconName.TriangleExclamation
		})
	end
end

local function shareEntryImage(configKey: string, imageShareTemplate: string, shareLinkData, entryPointKey: string?, data, data2)
	if isImageShareInProgress() then
		return
	end

	local flag = false
	local v = {
		requestTemplateImage(configKey, imageShareTemplate, {
			scrimOpacity = data2.scrimOpacity,
			showCloseButton = data2.showCloseButton,
			closeButtonCorner = data2.closeButtonCorner,
			onDismissed = function()
				flag = true
			end
		}),
		(resolveShareUrl(shareLinkData):catch(function(p): nil
			data.dependencies.logger.reportError(
				SduiErrorType.FailedToExecuteAction,
				{
					name = SduiActionType.Share,
					message = `Share link failed open: {tostring(p)}`
				},
				data.appPage
			)
			return nil
		end))
	}
	Promise.all(v):andThen(function(list)
		if flag then
			return
		end

		local item = list[1]
		local item2 = list[2]
		default:shareImage({
			context = shareLinkData.shareUrlContext or "",
			image = item,
			url = item2
		})
	end):catch(function(p)
		local v2 = tostring(p)

		if
			string.find(v2, "PageEntryImageShare was cancelled", 1, true) ~= nil
			or string.find(v2, "PageEntryImageShare was unmounted", 1, true) ~= nil
			or string.find(v2, "The screenshot was cancelled", 1, true) ~= nil
		then
			return
		end

		reportShareFailure(p, entryPointKey, data)
	end)
end

return function(p, p2, data)
	local actionParams

	if p then
		actionParams = p.actionParams or nil
	end

	if actionParams == nil then
		data.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = SduiActionType.Share, message = "Missing actionParams" },
			data.appPage
		)
		return
	end

	local shareLinkData = actionParams.shareLinkData or {}
	local entryPointKey = actionParams.entryPointKey or nil
	local shareUrlContext = shareLinkData.shareUrlContext or ""

	local imageShareTemplate = actionParams.imageShareTemplate
	local configKey = data.configKey

	if
		FFlagSduiImageShare
		and configKey ~= nil
		and typeof(imageShareTemplate) == "string"
		and imageShareTemplate ~= ""
	then
		local previewScrimOpacity = actionParams.previewScrimOpacity
		local previewCloseButtonCorner = actionParams.previewCloseButtonCorner

		if type(previewScrimOpacity) ~= "number" then
			previewScrimOpacity = nil
		end

		local v = {
			scrimOpacity = previewScrimOpacity,
			showCloseButton = actionParams.showPreviewCloseButton == true,
			closeButtonCorner = 0
		}

		if type(previewCloseButtonCorner) ~= "string" then
			previewCloseButtonCorner = nil
		end

		v.closeButtonCorner = previewCloseButtonCorner
		shareEntryImage(configKey, imageShareTemplate, shareLinkData, entryPointKey, data, v)
	else
		local v = nil
		local stamp = nil
		local v2

		if shareLinkData.linkType ~= nil then
			local linkType = shareLinkData.linkType

			local linkData = shareLinkData.linkData

			if linkData == nil then
				v2 = Promise.reject(`Missing linkData in ShareLinkFetchData (linkType={linkType})`)
			elseif FFlagSduiImageShare and linkType == "LandingPage" then
				v2 = fetchLandingPageShareUrl(linkType, linkData)
			elseif FFlagSduiImageShare then
				local function fn(p3: string, p4: string)
					v = p3
					stamp = p4
				end

				v2 = fetchShortShareUrl(linkType, linkData, fn) -- inferred equivalent call
			else
				v2 = fetchShareLinkId(linkType, linkData):andThen(function(linkId: string)
					v = linkId
					stamp = tostring(DateTime.now().UnixTimestampMillis)
					return urlBuilder.sharelinks.shortUrl({
						linkId = linkId,
						type = linkType,
						stamp = stamp
					})
				end)
			end
		else
			local url = shareLinkData.url

			if url == nil then
				v2 = Promise.reject("Missing url in shareLinkData")
			else
				v2 = Promise.resolve(url)
			end
		end

		v2:andThen(function(url: string)
			default:shareUrl({ context = shareUrlContext, url = url })

			if isDesktopPlatform() and entryPointKey then -- inferred equivalent call
				local formatted = data.dependencies.localization:Format("Feature.GameDetails.Toast.LinkCopied")
				getSduiPageEntrySnackbarStore().show(entryPointKey, {
					title = formatted,
					icon = Foundation.Enums.IconName.CircleCheck
				})
			end

			if shareLinkData.linkType == "ExperienceDetails" then
				local v3 = getActionTelemetryFieldValue(p, p2, "rootPlaceId")
					or getActionTelemetryFieldValue(p, p2, "placeId")

				if v3 ~= nil then
					local ctx = getActionTelemetryFieldValue(p, p2, "ctx") or "ExperienceDetailsShare"

					if FFlagLuaAppAddUniverseIdToEngagementEvents then
						local v4 = getActionTelemetryFieldValue(p, p2, "universeId")

						if v4 == nil and type(shareLinkData.linkData) == "table" then
							v4 = shareLinkData.linkData.universeId
						end

						local placeId = tostring(v3)

						local linkId = v
						local stamp2 = stamp
						local v5

						if v4 ~= nil then
							v5 = tostring(v4)
						end

						logExperienceDetailsShareAnalytics(placeId, ctx, linkId, stamp2, v5)
					else
						logExperienceDetailsShareAnalytics(tostring(v3), ctx, v, stamp)
					end
				end
			end
		end):catch(function(p3)
			if FFlagSduiImageShare then
				reportShareFailure(p3, entryPointKey, data)
				return
			end

			data.dependencies.logger.reportError(
				SduiErrorType.FailedToExecuteAction,
				{ name = SduiActionType.Share, message = tostring(p3) },
				data.appPage
			)

			if entryPointKey then
				local formatted = data.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong")
				getSduiPageEntrySnackbarStore().show(entryPointKey, {
					title = formatted,
					icon = Foundation.Enums.IconName.TriangleExclamation
				})
			end
		end)
	end
end
