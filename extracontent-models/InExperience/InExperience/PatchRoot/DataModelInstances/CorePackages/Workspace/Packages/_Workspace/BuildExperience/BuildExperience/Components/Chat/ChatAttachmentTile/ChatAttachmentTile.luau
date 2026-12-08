local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local ChatAttachmentTileStatus = require(script.Parent.ChatAttachmentTileStatus)

local FoundationProvider = Foundation.FoundationProvider
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Progress = Foundation.Progress
local View = Foundation.View

local ButtonVariant = Foundation.Enums.ButtonVariant
local ColorMode = Foundation.Enums.ColorMode
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local ProgressShape = Foundation.Enums.ProgressShape
local ProgressSize = Foundation.Enums.ProgressSize
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

local function ColorModeScope(props)
	local v = usePreferences()

	return React.createElement(View, { Size = UDim2.fromScale(1, 1), ZIndex = props.ZIndex }, {
		Provider = React.createElement(FoundationProvider, {
			colorMode = props.colorMode,
			preferences = {
				preferredTextSize = v.preferredTextSize,
				preferredTransparency = v.preferredTransparency,
				reducedMotion = v.reducedMotion
			}
		}, props.children)
	})
end

local function PendingOverlay(props)
	local v = useTokens()
	local groupTransparency = React.useBinding(0)
	local v2 = props.status == ChatAttachmentTileStatus.Error

	local createElement = React.createElement
	local v3 = {
		backgroundStyle = v.Color.Common.Scrim,
		onActivated = 0,
		tag = "size-full radius-medium",
		ZIndex = 2,
		testId = 0
	}
	local onActivated

	if v2 then
		onActivated = props.onRetry
	end

	v3.onActivated = onActivated

	v3.testId = `{props.testId}.Scrim`

	local createElement2 = React.createElement
	local v4 = { colorMode = ColorMode.Dark }
	local createElement3 = React.createElement
	local v5 = {
		tag = "position-center-center anchor-center-center auto-xy",
		testId = `{props.testId}.Status`
	}
	local indicator

	if v2 then
		indicator = React.createElement(Icon, {
			name = IconName.TriangleExclamation,
			size = IconSize.Small,
			testId = `{props.testId}.ErrorIcon`
		})
	else
		indicator = React.createElement(View, {
			GroupTransparency = groupTransparency,
			tag = "auto-xy clip"
		}, {
			Progress = React.createElement(Progress, {
				shape = ProgressShape.Circle,
				size = ProgressSize.Small,
				testId = `{props.testId}.Progress`
			})
		})
	end

	return createElement(View, v3, {
		DarkMode = createElement2(ColorModeScope, v4, {
			Status = createElement3(View, v5, { Indicator = indicator })
		})
	})
end

local function ChatAttachmentTile(props)
	local v = useTokens()

	if not (props.aspectRatio > 0 and props.aspectRatio < 1e999) then
		error(`ChatAttachmentTile needs a positive, finite aspectRatio, got {props.aspectRatio}`)
	end

	local testId = props.testId or "ChatAttachmentTile"
	local tile = props.tile
	local status = tile.status or ChatAttachmentTileStatus.Ready
	local v2 = status == ChatAttachmentTileStatus.Ready
	local size_2000 = v.Size.Size_2000
	local xSmall = v.Padding.XSmall
	local isMedia = props.isMedia or not v2
	local remove

	if tile.onRemove ~= nil then
		local createElement = React.createElement
		local v3 = {
			AnchorPoint = Vector2.new(1, 0),
			icon = IconName.X,
			isCircular = true,
			onActivated = tile.onRemove,
			Position = UDim2.new(1, -xSmall, 0, xSmall),
			size = InputSize.XSmall,
			variant = 0,
			ZIndex = 4,
			testId = 0
		}
		local variant

		if isMedia then
			variant = ButtonVariant.OverMedia
		else
			variant = ButtonVariant.Utility
		end

		v3.variant = variant

		v3.testId = `{testId}.Remove`
		remove = createElement(IconButton, v3)
	end

	local createElement = React.createElement
	local v3 = {
		LayoutOrder = tile.LayoutOrder,
		Size = UDim2.fromOffset(math.round(size_2000 * props.aspectRatio / 2) * 2, size_2000),
		tag = "radius-medium clip bg-surface-100",
		testId = testId
	}

	local v4 = {
		Content = React.createElement(React.Fragment, nil, props.children),
		Pending = 0,
		Press = 0,
		Remove = 0
	}
	local pending

	if not v2 then
		pending = React.createElement(PendingOverlay, {
			status = status,
			onRetry = tile.onRetry,
			testId = testId
		})
	end

	v4.Pending = pending
	local press

	if v2 and tile.onActivated ~= nil then
		press = React.createElement(View, {
			onActivated = tile.onActivated,
			tag = "size-full radius-medium",
			ZIndex = 3,
			testId = `{testId}.Press`
		})
	end

	v4.Press = press

	if isMedia and remove ~= nil then
		remove = React.createElement(ColorModeScope, { colorMode = ColorMode.Light, ZIndex = 4 }, {
			Remove = remove
		})
	end

	v4.Remove = remove
	return createElement(View, v3, v4)
end

return ChatAttachmentTile
