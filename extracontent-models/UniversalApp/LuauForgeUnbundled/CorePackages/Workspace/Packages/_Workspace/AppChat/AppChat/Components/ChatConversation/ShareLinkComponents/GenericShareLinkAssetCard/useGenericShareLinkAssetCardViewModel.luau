local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Localization").Hooks.useLocalization
local useAssetFetchStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.useAssetFetchStatus

local AppTelemetryLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/Layers/AppTelemetryLayer")
local AssetCardTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/AssetCardView/AssetCardTypes")
local GenericShareLinkTelemetryEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/ShareLinkComponents/GenericShareLinkAssetCard/GenericShareLinkTelemetryEvents")
local GetShareLinkV2Store = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetShareLinkV2Store")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Grouping/MessageGroupShape")
local FFlagAppChatGenericShareLinkPreview = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatGenericShareLinkPreview")

require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Utils/RobloxUrlUtils/ShareLinkClassification")
local ShareLinkV2Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Utils/RobloxUrlUtils/ShareLinkV2Enums")
local loadFoundationCloudAsset = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/loadFoundationCloudAsset")
local useIsInExperience = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsInExperience")
local useTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/useTelemetry")

local function toAbsoluteUrl(value)
	if string.match(value, "^%a[%w+.-]*://") then
		return value
	end

	return `https://{value}`
end

local function openInApp(p2)
	local LinkingProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/LinkingProtocol")
	local deepLinkSource = LinkingProtocol.Enums.DeepLinkSource
	local default = LinkingProtocol.LinkingProtocol.default

	if default:isInternalDlicEnabled() then
		local internalDlic = default:createInternalDlic(p2, deepLinkSource.LuaInternal)

		if internalDlic ~= nil and internalDlic ~= "" then
			default:detectDeeplinkIntent(internalDlic)
			return
		end
	end

	default:detectURL(p2)
end

local function useGenericShareLinkAssetCardViewModel(data)
	local v5 = React.useMemo(function()
		local v6 = loadFoundationCloudAsset("pictograms/logo")
		return Content.fromUri(v6)
	end, {})

	local v6 = useLocalization({ errorText = "Feature.Chat.Label.ContentLoadingFailed" })

	local v7 = useIsInExperience()

	local v8 = useTelemetry(AppTelemetryLayer.Context)
	local ref = React.useRef(v8)
	ref.current = v8

	local linkId = data.linkId
	local linkType = data.linkType or ShareLinkV2Enums.LinkType.Unknown
	local v9 = if data.isInvalid then data.status or ShareLinkV2Enums.Status.Invalid else ShareLinkV2Enums.Status.Valid

	React.useEffect(function()
		if GetShareLinkV2Store(false).claimFirstRenderLog(linkId) then
			ref.current.emit(GenericShareLinkTelemetryEvents.Rendered, { linkType = linkType, status = v9 })
		end
	end, { linkId, linkType, v9 })

	local url = data.url
	local v10 = if string.match(url, "^%a[%w+.-]*://") then url else `https://{url}`

	local state, setState = React.useState(false)

	React.useEffect(function()
		if v7 or data.isInvalid then
			setState(false)
			return nil
		end

		local v11 = false
		setState(false)

		require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/LinkingProtocol").LinkingProtocol.default:isURLRegistered(v10):catch(function(): boolean
			return false
		end):andThen(function(p2)
			if not v11 then
				setState(p2 == true)
			end
		end)

		return function()
			v11 = true
		end
	end, { v7, data.isInvalid, v10 })

	local v11 = React.useMemo(function()
		if v7 or data.isInvalid or not state then
			return nil
		end

		return function()
			ref.current.emit(GenericShareLinkTelemetryEvents.Tapped, { linkType = linkType })
			openInApp(v10)
		end
	end, { v7, data.isInvalid, state, v10, linkType })

	local preview = if FFlagAppChatGenericShareLinkPreview then data.preview else nil
	local v12

	if preview and preview.assetId then
		v12 = `rbxthumb://type=Asset&id={preview.assetId}&w={420}&h={420}`
	else
		v12 = nil
	end

	local v13

	if FFlagAppChatGenericShareLinkPreview then
		local v14 = useAssetFetchStatus(v12)
		v13 = v14 == Enum.AssetFetchStatus.Failure or v14 == Enum.AssetFetchStatus.TimedOut
	else
		v13 = false
	end

	local title = if preview then preview.title or preview.description else nil
	local description = if preview and preview.title then preview.description else nil

	return React.useMemo(function()
		if data.isInvalid then
			return {
				status = AssetCardTypes.Status.Error,
				groupShape = data.groupShape,
				errorText = v6.errorText,
				media = { aspectRatio = 2, isSelectable = false }
			}
		end

		local content = if v12 and not v13 then Content.fromUri(v12) else nil

		return {
			status = AssetCardTypes.Status.Ready,
			groupShape = data.groupShape,
			mediaRef = data.mediaRef,
			media = {
				image = content or v5,
				aspectRatio = v12 and 1 or 2,
				isPictogram = content == nil,
				pictogramScale = 1,
				imageScale = content and 0.75 or nil,
				onActivated = v11,
				isSelectable = v11 ~= nil
			},
			footer = {
				titleText = title or url,
				titleMaxLines = 2,
				subtitleText = description,
				onActivated = v11
			}
		}
	end, {
		data.isInvalid,
		data.groupShape,
		data.mediaRef,
		v5,
		v6.errorText,
		url,
		v11,
		v12,
		v13,
		title,
		description
	})
end

return useGenericShareLinkAssetCardViewModel
