local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Chip = Foundation.Chip
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View

local ButtonVariant = Foundation.Enums.ButtonVariant
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function noop() end

local function InGameBuildShellComposer(props)
	local text = props.draftText == nil and "" or string.gsub(props.draftText, "%s+", " ")
	local contentdefault = string.match(text, "%S") ~= nil
	local attachmentCount = props.attachmentCount or 0
	local testIdPrefix = props.testIdPrefix

	local createElement = React.createElement
	local v = {
		tag = "col align-x-center gap-small size-full-0 auto-y",
		testId = `{testIdPrefix}-composer-container`
	}
	local attachmentCount2

	if attachmentCount > 0 then
		attachmentCount2 = React.createElement(Chip, {
			LayoutOrder = 1,
			leading = IconName.Image,
			onActivated = props.onActivated,
			size = ChipSize.Small,
			text = props.attachmentCountText or "",
			variant = ChipVariant.Standard,
			testId = `{testIdPrefix}-attachment-count`
		})
	end

	local createElement2 = React.createElement
	local v2 = {
		LayoutOrder = 2,
		onActivated = props.onActivated,
		stateLayer = { affordance = StateLayerAffordance.None },
		tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-xsmall stroke-default radius-circle bg-shift-100",
		testId = `{testIdPrefix}-composer`
	}
	local v3 = {
		Add = React.createElement(IconButton, {
			LayoutOrder = 1,
			icon = IconName.PlusLarge,
			onActivated = props.onActivated,
			size = InputSize.Small,
			testId = `{testIdPrefix}-composer-add`,
			variant = ButtonVariant.Utility
		}),
		Draft = 0,
		Select = 0,
		Capture = 0
	}

	local createElement3 = React.createElement

	if not contentdefault then
		text = props.placeholder
	end

	v3.Draft = createElement3(Text, {
		LayoutOrder = 2,
		Text = text,
		tag = {
			["fill auto-y text-body-large text-align-x-left text-truncate-end"] = true,
			["content-default"] = contentdefault,
			["content-muted"] = not contentdefault
		},
		testId = `{testIdPrefix}-composer-draft`
	})
	local selection

	if props.showAttachTools ~= false then
		selection = React.createElement(IconButton, {
			LayoutOrder = 3,
			icon = IconName.CursorStars,
			isDisabled = props.isAttachingDisabled,
			onActivated = props.onSelectionActivated or noop,
			size = InputSize.Small,
			testId = `{testIdPrefix}-select`,
			variant = ButtonVariant.Utility
		})
	end

	v3.Select = selection
	local capture

	if props.showAttachTools ~= false then
		capture = React.createElement(IconButton, {
			LayoutOrder = 4,
			icon = IconName.FrameCameraCenter,
			isDisabled = props.isAttachingDisabled,
			onActivated = props.onCaptureActivated or noop,
			size = InputSize.Small,
			testId = `{testIdPrefix}-capture`,
			variant = ButtonVariant.Utility
		})
	end

	v3.Capture = capture
	return createElement(View, v, {
		AttachmentCount = attachmentCount2,
		Composer = createElement2(View, v2, v3)
	})
end

return InGameBuildShellComposer
