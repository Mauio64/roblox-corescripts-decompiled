local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local sheet = Foundation.Sheet
local text = Foundation.Text
local view = Foundation.View

local function ChatTextAttachmentPreviewSheet(props)
	local testId = props.testId or "ChatTextAttachmentPreviewSheet"
	local v5, v6 = React.useBinding(0)

	local createElement = React.createElement
	local root = sheet.Root
	local v7 = {
		onClose = props.onClose,
		snapPoints = { 1 },
		testId = testId
	}

	local createElement2 = React.createElement
	local header = sheet.Header
	local v10 = if props.title ~= nil then React.createElement(text, {
		LayoutOrder = 1,
		Text = props.title,
		tag = "shrink auto-xy text-heading-small text-wrap text-align-x-left content-emphasis",
		testId = `{testId}.Title`
	}) else nil
	return createElement(root, v7, {
		Header = createElement2(header, { hasCloseAffordance = true }, { Title = v10 }),
		Content = React.createElement(sheet.Content, nil, {
			BodyViewport = React.createElement(view, {
				LayoutOrder = 1,
				Size = v5:map(function(p2)
					return UDim2.new(1, 0, 0, (math.ceil(p2)))
				end)
			}, {
				BodyLayout = React.createElement(view, {
					Size = UDim2.new(1, 0, 0, 100000)
				}, {
					Body = React.createElement(text, {
						onAbsoluteSizeChanged = function(p2)
							v6(p2.AbsoluteSize.Y)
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
