local module = require("@luauforge/bundled/ekH")
local module2 = require("@luauforge/bundled/emh")
local module3 = require("@luauforge/bundled/emq")
local getTextSize = require("@luauforge/bundled/emx").GetTextSize

local module4 = require("@luauforge/bundled/emr")

local interactable = module3.Core.Control.Interactable
local useStyle = module3.Core.Style.useStyle
local useSelectionCursor = module3.App.SelectionImage.useSelectionCursor
local cursorKind = module3.App.SelectionImage.CursorKind
local useTokens = module2.Hooks.useTokens
local normalizeFontFace = module2.Utility.normalizeFontFace

local vector2 = Vector2.new(10000, 10000)

local function LegacyCategoryButton(props)
	local v5 = useStyle()
	local v6 = useTokens()
	local v7 = useSelectionCursor(cursorKind.NavHighlight)

	local theme = v5.Theme
	local font = v5.Font
	local v8 = font.BaseSize * font.Header2.RelativeSize
	local font2 = v6.Typography.TitleLarge.Font

	local x = getTextSize(props.text, v8, font2, vector2).X
	local v9 = if props.isSelected then theme.TextEmphasis else theme.TextMuted

	local id = props.id
	local onActivated = props.onActivated
	local v10 = module.useCallback(function()
		onActivated(id)
	end, { onActivated, id })

	local createElement = module.createElement
	local v12 = {
		["Size"] = nil,
		Size = UDim2.new(0, x + module4.CATEGORY_BUTTON_PADDING, 1, 0),
		BackgroundTransparency = 1,
		LayoutOrder = props.layoutOrder,
		ref = props.frameRef
	}
	local tag = module.Tag
	local v13 = if props.testId then `data-testid={props.testId}` else nil
	v12[tag] = v13
	return createElement("Frame", v12, {
		Button = module.createElement(interactable, {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			SelectionImageObject = v7,
			[module.Event.Activated] = v10
		}, {
			Label = module.createElement("TextLabel", {
				Text = props.text,
				TextSize = v8,
				TextColor3 = v9.Color,
				TextTransparency = v9.Transparency,
				FontFace = normalizeFontFace(font2),
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1
			})
		})
	})
end

return module.memo(LegacyCategoryButton)
