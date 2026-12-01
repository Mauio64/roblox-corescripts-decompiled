local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local Divider = require(Foundation.Components.Divider)
local SectionHeaderFade = require(script.Parent.SectionHeaderFade)
local Text = require(Foundation.Components.Text)
local View = require(Foundation.Components.View)
local useSectionHeaderLayout = require(script.Parent.useSectionHeaderLayout)

local function getSectionBreak(flag: boolean, p: string?, flag2: boolean)
	if flag2 and p ~= nil then
		return true, nil
	end

	return flag, p
end

local function SectionTitle(props)
	local v = props.animatedTitleRowSize ~= nil
	local createElement = React.createElement
	local size

	if v then
		size = props.animatedTitleRowSize
	elseif props.isHeld and props.heldWidth ~= nil then
		size = UDim2.fromOffset(props.heldWidth, 0)
	else
		size = UDim2.fromScale(1, 0)
	end

	local v2 = {
		LayoutOrder = 2,
		Size = size,
		sizeConstraint = props.titleMinHeight ~= nil and not v and {
			MinSize = Vector2.new(0, props.titleMinHeight)
		} or nil,
		tag = v and "row align-y-center padding-left-medium padding-right-small clip" or "row align-y-center auto-y padding-left-medium padding-right-small",
		testId = `{props.testId}--section-title-row`
	}

	local createElement2 = React.createElement
	local v3 = {
		tag = "size-full-0 auto-y text-caption-medium text-align-x-left text-truncate-end content-muted",
		testId = `{props.testId}--section-title`,
		Text = props.sectionTitle,
		textStyle = 0
	}
	local textStyle

	if props.textTransparency ~= nil then
		textStyle = props.textTransparency:map(function(transparency: number)
			return { Transparency = transparency }
		end)
	end

	v3.textStyle = textStyle
	return createElement(View, v2, { Text = createElement2(Text, v3) })
end

local function PaddedDivider(props)
	local padded

	if props.transparency == nil then
		padded = React.createElement(View, {
			LayoutOrder = props.dividerRevealSize == nil and 1 or nil,
			tag = "size-full-0 auto-y padding-y-small",
			testId = `{props.testId}--divider-padding`
		}, { Line = props.divider })
	else
		padded = React.createElement(SectionHeaderFade, {
			contentSize = Enum.AutomaticSize.Y,
			isFading = props.isFading,
			LayoutOrder = props.dividerRevealSize == nil and 1 or nil,
			tag = "size-full-0 auto-y padding-y-small",
			testId = `{props.testId}--divider-padding`,
			transparency = props.transparency
		}, props.divider)
	end

	if props.dividerRevealSize == nil then
		return padded
	end

	return React.createElement(
		View,
		{
			LayoutOrder = 1,
			Size = props.dividerRevealSize,
			tag = "clip",
			testId = `{props.testId}--divider-clip`
		},
		{ Padded = padded }
	)
end

local function SectionHeader(props)
	local isHeld = props.isHeld
	local heldWidth = props.heldWidth
	local hasSectionPadding = props.hasSectionPadding

	local transparency, animatedTitleRowSize, dividerRevealSize, titleMinHeight = useSectionHeaderLayout(
		hasSectionPadding,
		props.collapseProgress,
		props.railWidth,
		isHeld,
		heldWidth
	)

	local v = props.hasDivider
	local sectionTitle = props.sectionTitle

	if props.isCompact and sectionTitle ~= nil then
		v = true
		sectionTitle = nil
	end

	local v2

	if props.sectionTitle == nil then
		v2 = false
	else
		v2 = not props.hasDivider
	end

	local v3 = v or v2 and (props.isTargetCollapsed == true or props.isResizing == true)

	if not v3 and sectionTitle == nil then
		return nil
	end

	local divider

	if v3 then
		local createElement = React.createElement
		local testId

		if props.hasDivider then
			testId = `{props.testId}--divider`
		else
			testId = `{props.testId}--section-divider`
		end

		divider = createElement(Divider, { LayoutOrder = 1, testId = testId })
	end

	if divider == nil or not hasSectionPadding then
		if divider ~= nil and v2 and transparency ~= nil then
			divider = React.createElement(SectionHeaderFade, {
				isFading = props.isResizing == true,
				transparency = transparency,
				contentSize = Enum.AutomaticSize.Y,
				tag = "size-full-0 auto-y",
				LayoutOrder = 1
			}, divider)
		end
	else
		local createElement = React.createElement

		if not v2 then
			dividerRevealSize = nil
		end

		local v4 = {
			divider = divider,
			dividerRevealSize = dividerRevealSize,
			isFading = props.isResizing == true,
			testId = props.testId,
			transparency = 0
		}

		if not v2 then
			transparency = nil
		end

		v4.transparency = transparency
		divider = createElement(PaddedDivider, v4)
	end

	local createElement = React.createElement
	local testId

	if props.sectionTitle ~= nil then
		testId = `{props.testId}--section`
	end

	local title

	if sectionTitle ~= nil then
		title = React.createElement(SectionTitle, {
			animatedTitleRowSize = animatedTitleRowSize,
			heldWidth = heldWidth,
			isHeld = isHeld,
			sectionTitle = sectionTitle,
			testId = props.testId,
			textTransparency = props.collapseProgress,
			titleMinHeight = titleMinHeight
		})
	end

	return createElement(
		View,
		{
			tag = "col size-full-0 auto-y padding-bottom-xxsmall clip",
			LayoutOrder = 1,
			testId = testId
		},
		{ Divider = divider, Title = title }
	)
end

return SectionHeader
