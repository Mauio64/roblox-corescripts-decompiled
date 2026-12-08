local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iMv")
local module3 = require("@luauforge/bundled/iMA")
local module4 = require("@luauforge/bundled/iMD")

local module5 = require("@luauforge/bundled/iMO")

local view = module2.View
local text = module2.Text
local useLocalization = module3.Hooks.useLocalization

local contentMaxWidth = module4.getGroupHeader().contentMaxWidth

local function GroupHeaderDescription(props)
	local v5 = useLocalization({ viewMore = "Feature.Friends.Action.ViewMore" })

	local state, setState = module.useState(0)
	local state2, setState2 = module.useState(0)

	local ref = module.useRef(nil)
	local state3, setState3 = module.useState(0)
	local v6 = module.useCallback(function(current)
		ref.current = current
		setState(current.AbsoluteSize.Y)
		setState3(current.AbsoluteSize.X)
	end, {})
	local v7 = module.useCallback(function(p2)
		setState2(p2.AbsoluteSize.Y)
	end, {})

	local v8 = string.gsub(props.text, "\r\n?", "\n")
	local v9 = string.gsub(v8, "\n+$", "")
	local v10 = #v9 > 0
	local v11 = state > 0 and state + 1 < state2

	local state4, setState4 = module.useState(nil)
	module.useLayoutEffect(function()
		local current = ref.current

		if not v11 or not current or state3 <= 0 then
			return
		end

		local v12 = {
			font = current:GetStyled("FontFace"),
			size = current:GetStyled("TextSize"),
			width = state3
		}

		local flag = true
		task.spawn(function()
			local v13 = module5(v9, "A\nA", v12)

			if flag then
				setState4({ source = v9, width = state3, height = state, text = v13 })
			end
		end)
		return function()
			flag = false
		end
	end, { v9, v11, state3, state })
	local text2

	if v11 and state4 and state4.source == v9 and state4.width == state3 and state4.height == state then
		text2 = state4.text
	end

	local v12 = v11 and text2 == nil

	if not (v10 or props.hasMoreDetails) then
		return nil
	end

	local createElement = module.createElement
	local v14 = {
		tag = "col gap-large size-full-0 auto-y",
		LayoutOrder = props.layoutOrder,
		testId = "GroupHeader.Description",
		sizeConstraint = {
			MaxSize = Vector2.new(contentMaxWidth, 1e999)
		}
	}

	local v15 = if v10 then module.createElement(text, {
		Text = text2 or v9,
		tag = "size-full-0 auto-y text-body-medium content-default text-wrap text-align-x-left text-align-y-top",
		sizeConstraint = v12 and {
			MaxSize = Vector2.new(1e999, (math.ceil(state)))
		} or nil,
		ClipsDescendants = v12,
		LayoutOrder = 1,
		testId = "GroupHeader.Description.Text"
	}) else nil

	local v16 = if props.hasMoreDetails then module.createElement(text, {
		Text = `<u>{v5.viewMore}</u>`,
		RichText = true,
		tag = "auto-xy text-body-medium radius-small content-emphasis",
		onActivated = props.onMoreActivated,
		LayoutOrder = 2,
		testId = "GroupHeader.Description.More"
	}) else nil
	return createElement(view, v14, {
		Text = v15,
		More = v16,
		CompactMeasure = module.createElement(text, {
			Text = "A\nA",
			tag = "size-full-0 auto-y text-body-medium content-default text-wrap text-align-x-left text-align-y-top",
			Visible = false,
			IgnoreLayout = true,
			onAbsoluteSizeChanged = v6
		}),
		FullMeasure = module.createElement(text, {
			Text = v9,
			tag = "size-full-0 auto-y text-body-medium content-default text-wrap text-align-x-left text-align-y-top",
			Visible = false,
			IgnoreLayout = true,
			onAbsoluteSizeChanged = v7
		})
	})
end

return GroupHeaderDescription
