local module = require("@luauforge/bundled/eaA")
local module2 = require("@luauforge/bundled/ecj")

local module3 = require("@luauforge/bundled/eck")
local module4 = require("@luauforge/bundled/ecs")

local useStyle = module2.Core.Style.useStyle
local springAnimatedItem = module2.Utility.SpringAnimatedItem
local imageSetLabel = module2.Core.ImageSet.ImageSetLabel
local component_assetstriangleUp_16 = module2.App.ImageSet.Images["component_assets/triangleUp_16"]

local function mapAnimatedValuesToProps(p2)
	return {
		Size = UDim2.new(0, p2.width, 1, 0),
		Position = UDim2.fromOffset(p2.position, 0)
	}
end

local function LegacyNavHighlight(props)
	local theme = useStyle().Theme

	local v5 = module4(props.selectedButtonInstance, props.scrollingFrameRef)
	local width = v5.width
	local position = v5.position

	local useArrowHighlight = props.useArrowHighlight

	local createElement = module.createElement
	local animatedFrame = springAnimatedItem.AnimatedFrame
	local v6 = {
		regularProps = { BackgroundTransparency = 1 },
		animatedValues = { width = width, position = position },
		mapValuesToProps = mapAnimatedValuesToProps,
		springOptions = module3.SPRING_SETTINGS
	}

	local v8 = if not useArrowHighlight then module.createElement("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, module3.HIGHLIGHT_THICKNESS),
		BorderSizePixel = 0,
		BackgroundColor3 = theme.IconEmphasis.Color,
		BackgroundTransparency = theme.IconEmphasis.Transparency
	}) else nil

	local v9 = if useArrowHighlight then module.createElement(imageSetLabel, {
		AnchorPoint = Vector2.new(0.5, 1),
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 1, 0),
		Size = UDim2.fromOffset(module3.HIGHLIGHT_ARROW_SIZE.X, module3.HIGHLIGHT_ARROW_SIZE.Y),
		Image = component_assetstriangleUp_16,
		ImageColor3 = theme.BackgroundContrast.Color,
		ImageTransparency = theme.BackgroundContrast.Transparency
	}) else nil
	return createElement(animatedFrame, v6, { Highlight = v8, ArrowHighlight = v9 })
end

return LegacyNavHighlight
