local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local ChatAttachmentTileStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentTile/ChatAttachmentTileStatus")

local foundationProvider = Foundation.FoundationProvider
local icon = Foundation.Icon
local iconButton = Foundation.IconButton
local progress = Foundation.Progress
local view = Foundation.View

local buttonVariant = Foundation.Enums.ButtonVariant
local colorMode = Foundation.Enums.ColorMode
local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local inputSize = Foundation.Enums.InputSize
local progressShape = Foundation.Enums.ProgressShape
local progressSize = Foundation.Enums.ProgressSize
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

local function ColorModeScope(props)
	local v5 = usePreferences()

	return React.createElement(view, {
		Size = UDim2.fromScale(1, 1),
		ZIndex = props.ZIndex
	}, {
		Provider = React.createElement(foundationProvider, {
			colorMode = props.colorMode,
			preferences = {
				preferredTextSize = v5.preferredTextSize,
				preferredTransparency = v5.preferredTransparency,
				reducedMotion = v5.reducedMotion
			}
		}, props.children)
	})
end

local function PendingOverlay(props)
	local v5 = useTokens()
	local v6 = React.useBinding(0)
	local v7 = props.status == ChatAttachmentTileStatus.Error

	local createElement = React.createElement
	local v9 = {
		backgroundStyle = v5.Color.Common.Scrim,
		onActivated = 0,
		tag = "size-full radius-medium",
		ZIndex = 2,
		testId = 0
	}
	local v10 = if v7 then props.onRetry else nil
	v9.onActivated = v10

	v9.testId = `{props.testId}.Scrim`

	local createElement2 = React.createElement
	local v13 = { colorMode = colorMode.Dark }
	local createElement3 = React.createElement
	local v16 = {
		tag = "position-center-center anchor-center-center auto-xy",
		testId = `{props.testId}.Status`
	}

	local v18 = if v7 then React.createElement(icon, {
		name = iconName.TriangleExclamation,
		size = iconSize.Small,
		testId = `{props.testId}.ErrorIcon`
	}) else React.createElement(view, { GroupTransparency = v6, tag = "auto-xy clip" }, {
		Progress = React.createElement(progress, {
			shape = progressShape.Circle,
			size = progressSize.Small,
			testId = `{props.testId}.Progress`
		})
	})
	return createElement(view, v9, {
		DarkMode = createElement2(ColorModeScope, v13, {
			Status = createElement3(view, v16, { Indicator = v18 })
		})
	})
end

local function ChatAttachmentTile(props)
	local v5 = useTokens()

	if not (props.aspectRatio > 0 and props.aspectRatio < 1e999) then
		error(`ChatAttachmentTile needs a positive, finite aspectRatio, got {props.aspectRatio}`)
	end

	local testId = props.testId or "ChatAttachmentTile"
	local tile = props.tile
	local status = tile.status or ChatAttachmentTileStatus.Ready
	local v6 = status == ChatAttachmentTileStatus.Ready
	local size_2000 = v5.Size.Size_2000
	local xSmall = v5.Padding.XSmall
	local isMedia = props.isMedia or not v6
	local v7

	if tile.onRemove ~= nil then
		local createElement = React.createElement
		local v9 = {
			AnchorPoint = Vector2.new(1, 0),
			icon = iconName.X,
			isCircular = true,
			onActivated = tile.onRemove,
			Position = UDim2.new(1, -xSmall, 0, xSmall),
			size = inputSize.XSmall,
			variant = 0,
			ZIndex = 4,
			testId = 0
		}
		local v10 = if isMedia then buttonVariant.OverMedia else buttonVariant.Utility
		v9.variant = v10

		v9.testId = `{testId}.Remove`
		v7 = createElement(iconButton, v9)
	end

	local createElement = React.createElement
	local v9 = {
		LayoutOrder = tile.LayoutOrder,
		Size = UDim2.fromOffset(math.round(size_2000 * props.aspectRatio / 2) * 2, size_2000),
		tag = "radius-medium clip bg-surface-100",
		testId = testId
	}

	local v10 = {
		Content = React.createElement(React.Fragment, nil, props.children),
		Pending = 0,
		Press = 0,
		Remove = 0
	}

	local v11 = if not v6 then React.createElement(PendingOverlay, {
		status = status,
		onRetry = tile.onRetry,
		testId = testId
	}) else nil
	v10.Pending = v11

	local v12 = if v6 and tile.onActivated ~= nil then React.createElement(view, {
		onActivated = tile.onActivated,
		tag = "size-full radius-medium",
		ZIndex = 3,
		testId = `{testId}.Press`
	}) else nil
	v10.Press = v12

	if isMedia and v7 ~= nil then
		v7 = React.createElement(ColorModeScope, {
			colorMode = colorMode.Light,
			ZIndex = 4
		}, {
			Remove = v7
		})
	end

	v10.Remove = v7
	return createElement(view, v9, v10)
end

return ChatAttachmentTile
