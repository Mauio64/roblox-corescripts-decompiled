local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local DiscoveryAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/DiscoveryAnalytics")

local default = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/ExternalContentSharingProtocol").ExternalContentSharingProtocol.default
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/Foundation")
local HttpRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/HttpRequest")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/Promise")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiCoreSystem")
local UrlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/UrlBuilder")

local sduiActionType = SduiCoreSystem.SduiActionType
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SduiSharedUtilities")
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore
local requestTemplateImage = SduiSharedUtilities.requestTemplateImage
local isImageShareInProgress = SduiSharedUtilities.isImageShareInProgress
local urlBase = UrlBuilder.UrlBase
local urlBuilder = UrlBuilder.UrlBuilder

local gameCopyExperienceLink = DiscoveryAnalytics.Events.gameCopyExperienceLink
local gameShareExperienceLink = DiscoveryAnalytics.Events.gameShareExperienceLink

local fFlagLuaAppAddUniverseIdToEngagementEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SharedFlags").FFlagLuaAppAddUniverseIdToEngagementEvents
local fFlagSduiImageShare = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedContent/SharedFlags").FFlagSduiImageShare

local function isDesktopPlatform(): boolean
	local platform = UserInputService:GetPlatform()
	return platform == Enum.Platform.Windows
		or platform == Enum.Platform.OSX
		or platform == Enum.Platform.UWP
end

local function logExperienceDetailsShareAnalytics(p2, p3, p4, p5, targetId)
	local localPlayer = Players.LocalPlayer

	if not localPlayer then
		return
	end

	local userId = tostring(localPlayer.UserId)
	local platform = UserInputService:GetPlatform()

	if
		platform == Enum.Platform.Windows
		or platform == Enum.Platform.OSX
		or platform == Enum.Platform.UWP
	then
		if not fFlagLuaAppAddUniverseIdToEngagementEvents then
			targetId = nil
		end

		gameCopyExperienceLink({
			ctx = p3,
			uid = userId,
			placeId = p2,
			stamp = p5,
			targetId = targetId
		}, p3)
	else
		local v6 = {
			ctx = p3,
			uid = userId,
			placeId = p2,
			shortShareLinkFailed = p4 == nil,
			shareToAppsflyer = true,
			stamp = p5,
			linkId = p4,
			targetId = nil
		}

		if not fFlagLuaAppAddUniverseIdToEngagementEvents then
			targetId = nil
		end

		v6.targetId = targetId
		gameShareExperienceLink(v6, p3)
	end
end

local function fetchLandingPageShareUrl(linkType, linkData)
	local v5 = urlBuilder.new({
		base = urlBase.APIS,
		path = "deeplinks/v2/get-or-create-static"
	})()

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
		requestFunction = function(p2, p3, p4)
			return HttpRequest.requestFunctions.RequestInternal(p2, p3, p4)
		end
	})(v5, "POST", { postBody = jsonEncode }):andThen(function(p2)
		local responseBody = p2.responseBody or p2.result

		if responseBody and typeof(responseBody.link) == "string" then
			return responseBody.link
		end

		error("Share link response missing link")
	end)
end

local function fetchShareLinkId(p2, p3)
	local v5 = urlBuilder.new({
		base = urlBase.APIS,
		path = "sharelinks/v1/get-or-create-link"
	})()

	local jsonEncode = HttpService:JSONEncode({
		linkType = p2,
		data = HttpService:JSONEncode(p3)
	})

	return HttpRequest.config({
		requestFunction = function(p4, p5, p6)
			return HttpRequest.requestFunctions.RequestInternal(p4, p5, p6)
		end
	})(v5, "POST", { postBody = jsonEncode }):andThen(function(p4)
		local responseBody = p4.responseBody or p4.result

		if responseBody and responseBody.linkId then
			return responseBody.linkId
		end

		error("Share link response missing linkId")
	end)
end

local function fetchShortShareUrl(linkType, linkData, callback)
	return fetchShareLinkId(linkType, linkData):andThen(function(p2)
		local unixTimestampMillis = tostring(DateTime.now().UnixTimestampMillis)

		if callback then
			callback(p2, unixTimestampMillis)
		end

		return urlBuilder.sharelinks.shortUrl({
			linkId = p2,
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

local function reportShareFailure(p2, p3, p4)
	p4.dependencies.logger.reportError(
		sduiErrorType.FailedToExecuteAction,
		{ name = sduiActionType.Share, message = tostring(p2) },
		p4.appPage
	)

	if p3 then
		local formatted = p4.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong")
		getSduiPageEntrySnackbarStore().show(p3, {
			title = formatted,
			icon = Foundation.Enums.IconName.TriangleExclamation
		})
	end
end

local function shareEntryImage(p2, p3, p4, p5, p6, data)
	if isImageShareInProgress() then
		return
	end

	local flag = false
	local v5 = {
		requestTemplateImage(p2, p3, {
			scrimOpacity = data.scrimOpacity,
			showCloseButton = data.showCloseButton,
			closeButtonCorner = data.closeButtonCorner,
			onDismissed = function()
				flag = true
			end
		}),
		(resolveShareUrl(p4):catch(function(p7): nil
			p6.dependencies.logger.reportError(
				sduiErrorType.FailedToExecuteAction,
				{
					name = sduiActionType.Share,
					message = `Share link failed open: {tostring(p7)}`
				},
				p6.appPage
			)
			return nil
		end))
	}
	Promise.all(v5):andThen(function(list)
		if flag then
			return
		end

		local item = list[1]
		local item2 = list[2]
		default:shareImage({
			context = p4.shareUrlContext or "",
			image = item,
			url = item2
		})
	end):catch(function(p7)
		local v6 = tostring(p7)

		if
			string.find(v6, "PageEntryImageShare was cancelled", 1, true) ~= nil
			or string.find(v6, "PageEntryImageShare was unmounted", 1, true) ~= nil
			or string.find(v6, "The screenshot was cancelled", 1, true) ~= nil
		then
			return
		end

		reportShareFailure(p7, p5, p6)
	end)
end

return function(p2, p3, data)
	local actionParams = if p2 then p2.actionParams or nil else nil

	if actionParams == nil then
		data.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{ name = sduiActionType.Share, message = "Missing actionParams" },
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
		fFlagSduiImageShare
		and configKey ~= nil
		and typeof(imageShareTemplate) == "string"
		and imageShareTemplate ~= ""
	then
		local previewScrimOpacity = actionParams.previewScrimOpacity
		local previewCloseButtonCorner = actionParams.previewCloseButtonCorner

		if type(previewScrimOpacity) ~= "number" then
			previewScrimOpacity = nil
		end

		local v6 = {
			scrimOpacity = previewScrimOpacity,
			showCloseButton = actionParams.showPreviewCloseButton == true,
			closeButtonCorner = 0
		}

		if type(previewCloseButtonCorner) ~= "string" then
			previewCloseButtonCorner = nil
		end

		v6.closeButtonCorner = previewCloseButtonCorner
		shareEntryImage(configKey, imageShareTemplate, shareLinkData, entryPointKey, data, v6)
	else
		local v6 = nil
		local v7 = nil
		local v8

		if shareLinkData.linkType ~= nil then
			local linkType = shareLinkData.linkType

			local linkData = shareLinkData.linkData

			if linkData == nil then
				v8 = Promise.reject(`Missing linkData in ShareLinkFetchData (linkType={linkType})`)
			elseif fFlagSduiImageShare and linkType == "LandingPage" then
				v8 = fetchLandingPageShareUrl(linkType, linkData)
			elseif fFlagSduiImageShare then
				local function fn(p4, unixTimestampMillis)
					v6 = p4
					v7 = unixTimestampMillis
				end

				v8 = fetchShareLinkId(linkType, linkData):andThen(function(p4)
					local unixTimestampMillis = tostring(DateTime.now().UnixTimestampMillis)

					if fn then
						fn(p4, unixTimestampMillis)
					end

					return urlBuilder.sharelinks.shortUrl({
						linkId = p4,
						type = linkType,
						stamp = unixTimestampMillis
					})
				end)
			else
				v8 = fetchShareLinkId(linkType, linkData):andThen(function(p4)
					v6 = p4
					v7 = tostring(DateTime.now().UnixTimestampMillis)
					return urlBuilder.sharelinks.shortUrl({
						linkId = p4,
						type = linkType,
						stamp = v7
					})
				end)
			end
		else
			local url = shareLinkData.url

			if url == nil then
				v8 = Promise.reject("Missing url in shareLinkData")
			else
				v8 = Promise.resolve(url)
			end
		end

		v8:andThen(function(p4)
			default:shareUrl({ context = shareUrlContext, url = p4 })
			local platform = UserInputService:GetPlatform()

			if
				(platform == Enum.Platform.Windows or platform == Enum.Platform.OSX or platform == Enum.Platform.UWP)
				and entryPointKey
			then
				local formatted = data.dependencies.localization:Format("Feature.GameDetails.Toast.LinkCopied")
				getSduiPageEntrySnackbarStore().show(entryPointKey, {
					title = formatted,
					icon = Foundation.Enums.IconName.CircleCheck
				})
			end

			if shareLinkData.linkType == "ExperienceDetails" then
				local v9 = getActionTelemetryFieldValue(p2, p3, "rootPlaceId")
					or getActionTelemetryFieldValue(p2, p3, "placeId")

				if v9 ~= nil then
					local v10 = getActionTelemetryFieldValue(p2, p3, "ctx") or "ExperienceDetailsShare"

					if fFlagLuaAppAddUniverseIdToEngagementEvents then
						local v11 = getActionTelemetryFieldValue(p2, p3, "universeId")

						if v11 == nil and type(shareLinkData.linkData) == "table" then
							v11 = shareLinkData.linkData.universeId
						end

						local v13 = tostring(v9)

						local v14 = v6
						local v15 = v7
						local v16 = if v11 ~= nil then tostring(v11) else nil
						logExperienceDetailsShareAnalytics(v13, v10, v14, v15, v16)
					else
						logExperienceDetailsShareAnalytics(tostring(v9), v10, v6, v7)
					end
				end
			end
		end):catch(function(p4)
			if fFlagSduiImageShare then
				reportShareFailure(p4, entryPointKey, data)
				return
			end

			data.dependencies.logger.reportError(
				sduiErrorType.FailedToExecuteAction,
				{ name = sduiActionType.Share, message = tostring(p4) },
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
