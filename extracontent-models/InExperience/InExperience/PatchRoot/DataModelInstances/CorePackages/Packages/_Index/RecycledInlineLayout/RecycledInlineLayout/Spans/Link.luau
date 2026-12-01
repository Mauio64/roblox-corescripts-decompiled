local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Toolkit = require(RecycledInlineLayout.Toolkit)

local function LinkDecorationView(props)
	local setSpanState = props.setSpanState
	local hover = Foundation.Hooks.useTokens().Color.State.Hover

	local ref = React.useRef(0)

	local v = React.useCallback(function()
		ref.current += 1
		setSpanState("hovered", true)
	end, { setSpanState })
	local v2 = React.useCallback(function()
		ref.current = math.max(ref.current - 1, 0)
		setSpanState("hovered", ref.current > 0)
	end, { setSpanState })

	local current = React.useRef({}).current

	for i = #current + 1, props.rowCapacity or 1 do
		current[i] = React.createRef()
	end

	Toolkit.Utils.useTestId(props.testId, current, props.rows:map(function(list)
		if list then
			return #list
		end

		return 0
	end))

	local mapped = props.spanState.hovered:map(function(p)
		return if p then hover.Transparency else 1
	end)

	local children = {}

	for i = 1, props.rowCapacity or 1 do
		local mapped2 = props.rows:map(function(list)
			return list and list[i]
		end)

		local formatted = `Row{i}`
		children[formatted] = React.createElement("TextButton", {
			ref = current[i],
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			BackgroundColor3 = hover.Color3,
			BackgroundTransparency = mapped,
			Visible = mapped2:map(function(p): boolean
				return p ~= nil
			end),
			Position = mapped2:map(function(p)
				if p then
					return (UDim2.fromOffset(p.position.X, p.position.Y))
				end

				return (UDim2.new())
			end),
			Size = mapped2:map(function(p)
				if p then
					return (UDim2.fromOffset(p.size.X, p.size.Y))
				end

				return (UDim2.new())
			end),
			[React.Event.Activated] = props.onActivated,
			[React.Event.MouseEnter] = v,
			[React.Event.MouseLeave] = v2
		})
	end

	return React.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, children)
end

local defineDecoration = Toolkit.defineDecoration({
	name = "LinkDecoration",
	view = React.memo(LinkDecorationView)
})

local defineSpan, definition = Toolkit.defineSpan({
	name = "Link",
	props = {
		onActivated = { layout = "none", delivery = "callback" },
		textStyle = { layout = "none", delivery = "binding" }
	},
	inherit = { "textStyle" },
	state = { hovered = false },
	decoration = defineDecoration
})

return { Link = defineSpan, LinkDecoration = defineDecoration, definition = definition }
