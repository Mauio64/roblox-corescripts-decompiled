local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local RichText = require(RecycledInlineLayout.Utils.RichText)
local TextBase = require(RecycledInlineLayout.Leaves.TextBase)
local useTestId = require(RecycledInlineLayout.Utils.useTestId)

local function TextView(props)
	local foundationProps = TextBase.foundationProps(props, Foundation.Hooks.useTokens())
	foundationProps.Size = UDim2.fromScale(1, 1)
	local ref = TextBase.useLineHeight(props.fontStyle)
	foundationProps.ref = ref
	useTestId(props.testId, { ref })

	local joinBindings = React.joinBindings({
		text = props.Text,
		tags = props.EngineTags,
		markup = props.Markup
	})
	foundationProps.Text = joinBindings:map(function(data)
		if data.markup == nil then
			return RichText.format(data.text or "", data.tags)
		end

		return data.markup
	end)

	foundationProps.RichText = joinBindings:map(function(p)
		return p.markup ~= nil or RichText.hasTags(p.tags)
	end)

	local strokeStyle = props.strokeStyle
	foundationProps.children = {
		Stroke = React.createElement("UIStroke", {
			Enabled = strokeStyle:map(function(p): boolean
				return p ~= nil
			end),
			Color = strokeStyle:map(function(p)
				if p and p.Color3 then
					return p.Color3
				end

				return (Color3.new(0, 0, 0))
			end),
			Transparency = strokeStyle:map(function(p)
				if p and p.Transparency then
					return p.Transparency
				end

				return 0
			end),
			Thickness = props.strokeThickness:map(function(value: number?)
				return value or 1
			end)
		})
	}

	return React.createElement(Foundation.Text, foundationProps)
end

return React.memo(TextView)
