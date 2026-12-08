local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View

local function ChatTextAttachmentPreviewSheet(props)
	local testId = props.testId or "ChatTextAttachmentPreviewSheet"
	local v, v2 = React.useBinding(0)

	local createElement = React.createElement
	local root = Sheet.Root
	local v3 = {
		onClose = props.onClose,
		snapPoints = { 1 },
		testId = testId
	}

	local createElement2 = React.createElement
	local header = Sheet.Header
	local title

	if props.title ~= nil then
		title = React.createElement(Text, {
			LayoutOrder = 1,
			Text = props.title,
			tag = "shrink auto-xy text-heading-small text-wrap text-align-x-left content-emphasis",
			testId = `{testId}.Title`
		})
	end

	return createElement(root, v3, {
		Header = createElement2(header, { hasCloseAffordance = true }, { Title = title }),
		Content = React.createElement(Sheet.Content, nil, {
			BodyViewport = React.createElement(View, {
				LayoutOrder = 1,
				Size = v:map(function(p: number)
					return UDim2.new(1, 0, 0, (math.ceil(p)))
				end)
			}, {
				BodyLayout = React.createElement(View, { Size = UDim2.new(1, 0, 0, 100000) }, {
					Body = React.createElement(Text, {
						onAbsoluteSizeChanged = function(p)
							v2(p.AbsoluteSize.Y)
						end,
						Text = props.text,
						tag = "size-full-0 auto-y padding-bottom-large text-body-medium text-wrap text-align-x-left content-default",
						testId = `{testId}.Body`
					})
				})
			})
		})
	})
end

return ChatTextAttachmentPreviewSheet
