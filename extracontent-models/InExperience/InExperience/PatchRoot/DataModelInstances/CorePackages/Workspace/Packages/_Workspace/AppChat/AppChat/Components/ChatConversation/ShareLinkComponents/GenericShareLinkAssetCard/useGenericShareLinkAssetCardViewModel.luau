local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local RoactUtils = require(parent.RoactUtils)
local useAssetFetchStatus = RoactUtils.Hooks.useAssetFetchStatus

local AppTelemetryLayer = require(AppChat.Telemetry.Layers.AppTelemetryLayer)
local AssetCardTypes = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardTypes)
local GenericShareLinkTelemetryEvents = require(script.Parent.GenericShareLinkTelemetryEvents)
local GetShareLinkV2Store = require(AppChat.Stores.GetShareLinkV2Store)
require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)
local FFlagAppChatGenericShareLinkPreview = require(AppChat.Flags.FFlagAppChatGenericShareLinkPreview)

require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkClassification)
local ShareLinkV2Enums = require(AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.ShareLinkV2Enums)
local loadFoundationCloudAsset = require(AppChat.Utils.loadFoundationCloudAsset)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)

local function toAbsoluteUrl(url: string) -- 1 equivalent call inferred from this helper
	if string.match(url, "^%a[%w+.-]*://") then
		return url
	end

	return `https://{url}`
end

local function openInApp(p: string)
	local LinkingProtocol = require(parent.LinkingProtocol)
	local deepLinkSource = LinkingProtocol.Enums.DeepLinkSource
	local default = LinkingProtocol.LinkingProtocol.default

	if default:isInternalDlicEnabled() then
		local internalDlic = default:createInternalDlic(p, deepLinkSource.LuaInternal)

		if internalDlic ~= nil and internalDlic ~= "" then
			default:detectDeeplinkIntent(internalDlic)
			return
		end
	end

	default:detectURL(p)
end

local function useGenericShareLinkAssetCardViewModel(data)
	local v = React.useMemo(function()
		local v = loadFoundationCloudAsset("pictograms/logo")
		return Content.fromUri(v)
	end, {})

	local v2 = useLocalization({ errorText = "Feature.Chat.Label.ContentLoadingFailed" })

	local v3 = useIsInExperience()

	local current = useTelemetry(AppTelemetryLayer.Context)
	local ref = React.useRef(current)
	ref.current = current

	local linkId = data.linkId
	local linkType = data.linkType or ShareLinkV2Enums.LinkType.Unknown
	local status

	if data.isInvalid then
		status = data.status or ShareLinkV2Enums.Status.Invalid
	else
		status = ShareLinkV2Enums.Status.Valid
	end

	React.useEffect(function()
		if GetShareLinkV2Store(false).claimFirstRenderLog(linkId) then
			ref.current.emit(GenericShareLinkTelemetryEvents.Rendered, {
				linkType = linkType,
				status = status
			})
		end
	end, { linkId, linkType, status })

	local url = data.url
	local absoluteUrl = toAbsoluteUrl(url) -- inferred equivalent call
	local state, setState = React.useState(false)

	React.useEffect(function()
		if v3 or data.isInvalid then
			setState(false)
			return nil
		end

		local v4 = false
		setState(false)

		local LinkingProtocol = require(parent.LinkingProtocol)
		LinkingProtocol.LinkingProtocol.default:isURLRegistered(absoluteUrl):catch(function(): boolean
			return false
		end):andThen(function(flag: boolean)
			if not v4 then
				setState(flag == true)
			end
		end)

		return function()
			v4 = true
		end
	end, { v3, data.isInvalid, absoluteUrl })

	local onActivated = React.useMemo(function()
		if v3 or data.isInvalid or not state then
			return nil
		end

		return function()
			ref.current.emit(GenericShareLinkTelemetryEvents.Tapped, { linkType = linkType })
			openInApp(absoluteUrl)
		end
	end, { v3, data.isInvalid, state, absoluteUrl, linkType })
	local preview

	if FFlagAppChatGenericShareLinkPreview then
		preview = data.preview
	end

	local v4

	if preview and preview.assetId then
		v4 = `rbxthumb://type=Asset&id={preview.assetId}&w={420}&h={420}`
	else
		v4 = nil
	end

	local v5

	if FFlagAppChatGenericShareLinkPreview then
		local v6 = useAssetFetchStatus(v4)
		v5 = v6 == Enum.AssetFetchStatus.Failure or v6 == Enum.AssetFetchStatus.TimedOut
	else
		v5 = false
	end

	local title

	if preview then
		title = preview.title or preview.description
	else
		title = nil
	end

	local description

	if preview and preview.title then
		description = preview.description
	else
		description = nil
	end

	return React.useMemo(function()
		if data.isInvalid then
			return {
				status = AssetCardTypes.Status.Error,
				groupShape = data.groupShape,
				errorText = v2.errorText,
				media = { aspectRatio = 2, isSelectable = false }
			}
		end

		local content

		if v4 and not v5 then
			content = Content.fromUri(v4)
		end

		return {
			status = AssetCardTypes.Status.Ready,
			groupShape = data.groupShape,
			mediaRef = data.mediaRef,
			media = {
				image = content or v,
				aspectRatio = v4 and 1 or 2,
				isPictogram = content == nil,
				pictogramScale = 1,
				imageScale = content and 0.75 or nil,
				onActivated = onActivated,
				isSelectable = onActivated ~= nil
			},
			footer = {
				titleText = title or url,
				titleMaxLines = 2,
				subtitleText = description,
				onActivated = onActivated
			}
		}
	end, {
		data.isInvalid,
		data.groupShape,
		data.mediaRef,
		v,
		v2.errorText,
		url,
		onActivated,
		v4,
		v5,
		title,
		description
	})
end

return useGenericShareLinkAssetCardViewModel
