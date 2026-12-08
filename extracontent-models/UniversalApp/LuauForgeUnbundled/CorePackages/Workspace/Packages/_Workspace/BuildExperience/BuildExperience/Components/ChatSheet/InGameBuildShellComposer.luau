local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local chip = Foundation.Chip
local iconButton = Foundation.IconButton
local text = Foundation.Text
local view = Foundation.View

local buttonVariant = Foundation.Enums.ButtonVariant
local chipSize = Foundation.Enums.ChipSize
local chipVariant = Foundation.Enums.ChipVariant
local iconName = Foundation.Enums.IconName
local inputSize = Foundation.Enums.InputSize
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance

local function noop() end

local function InGameBuildShellComposer(props)
	local v5 = props.draftText == nil and "" or string.gsub(props.draftText, "%s+", " ")
	local v6 = string.match(v5, "%S") ~= nil
	local attachmentCount = props.attachmentCount or 0
	local testIdPrefix = props.testIdPrefix

	local createElement = React.createElement
	local v8 = {
		tag = "col align-x-center gap-small size-full-0 auto-y",
		testId = `{testIdPrefix}-composer-container`
	}

	local v10 = if attachmentCount > 0 then React.createElement(chip, {
		LayoutOrder = 1,
		leading = iconName.Image,
		onActivated = props.onActivated,
		size = chipSize.Small,
		text = props.attachmentCountText or "",
		variant = chipVariant.Standard,
		testId = `{testIdPrefix}-attachment-count`
	}) else nil

	local createElement2 = React.createElement
	local v12 = {
		LayoutOrder = 2,
		onActivated = props.onActivated,
		stateLayer = { affordance = stateLayerAffordance.None },
		tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-xsmall stroke-default radius-circle bg-shift-100",
		testId = `{testIdPrefix}-composer`
	}
	local v13 = {
		Add = React.createElement(iconButton, {
			LayoutOrder = 1,
			icon = iconName.PlusLarge,
			onActivated = props.onActivated,
			size = inputSize.Small,
			testId = `{testIdPrefix}-composer-add`,
			variant = buttonVariant.Utility
		}),
		Draft = 0,
		Select = 0,
		Capture = 0
	}

	local createElement3 = React.createElement

	if not v6 then
		v5 = props.placeholder
	end

	v13.Draft = createElement3(text, {
		LayoutOrder = 2,
		Text = v5,
		tag = {
			["fill auto-y text-body-large text-align-x-left text-truncate-end"] = true,
			["content-default"] = v6,
			["content-muted"] = not v6
		},
		testId = `{testIdPrefix}-composer-draft`
	})

	local v16 = if props.showAttachTools ~= false then React.createElement(iconButton, {
		LayoutOrder = 3,
		icon = iconName.CursorStars,
		isDisabled = props.isAttachingDisabled,
		onActivated = props.onSelectionActivated or noop,
		size = inputSize.Small,
		testId = `{testIdPrefix}-select`,
		variant = buttonVariant.Utility
	}) else nil
	v13.Select = v16

	local v17 = if props.showAttachTools ~= false then React.createElement(iconButton, {
		LayoutOrder = 4,
		icon = iconName.FrameCameraCenter,
		isDisabled = props.isAttachingDisabled,
		onActivated = props.onCaptureActivated or noop,
		size = inputSize.Small,
		testId = `{testIdPrefix}-capture`,
		variant = buttonVariant.Utility
	}) else nil
	v13.Capture = v17
	return createElement(view, v8, {
		AttachmentCount = v10,
		Composer = createElement2(view, v12, v13)
	})
end

return InGameBuildShellComposer
