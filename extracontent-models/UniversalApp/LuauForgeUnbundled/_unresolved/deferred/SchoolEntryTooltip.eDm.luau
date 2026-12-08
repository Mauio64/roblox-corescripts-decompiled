local module = require("@luauforge/deferred/eCI")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceSideSheet/Foundation")
local popover = Foundation.Popover
local popoverAlign = Foundation.Enums.PopoverAlign
local popoverSide = Foundation.Enums.PopoverSide
local radius = Foundation.Enums.Radius
local text = Foundation.Text
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local useLocalization = require("@luauforge/deferred/eDo").Hooks.useLocalization

local module3 = require("@luauforge/deferred/eCO")
require("@luauforge/deferred/eCK")
local module4 = require("@luauforge/deferred/eDp")

local function SchoolEntryTooltip(props)
	local v5 = useTokens()
	local v6 = module3[props.variant]
	local v8 = { title = v6.TITLE, body = 0 }

	local v9 = if module4 and props.isCollegeCopy == true and v6.COLLEGE_BODY ~= nil then v6.COLLEGE_BODY else v6.BODY
	v8.body = v9
	local v10 = useLocalization(v8)

	return module.createElement(popover.Root, { isOpen = true }, {
		Anchor = module.createElement(popover.Anchor, { anchorRef = props.anchorRef }),
		Content = module.createElement(popover.Content, {
			hasArrow = true,
			side = popoverSide.Bottom,
			align = popoverAlign.Center,
			radius = radius.Small,
			backgroundStyle = v5.Color.System.Contrast
		}, {
			Layout = module.createElement(
				view,
				{ tag = "col gap-xsmall auto-xy padding-x-small padding-y-small" },
				{
					Title = module.createElement(text, {
						LayoutOrder = 1,
						Text = v10.title,
						tag = "auto-xy text-caption-medium text-align-x-left content-inverse-emphasis"
					}),
					Body = module.createElement(text, {
						LayoutOrder = 2,
						Text = v10.body,
						tag = "auto-xy text-body-small text-wrap text-align-x-left content-inverse-default",
						sizeConstraint = { MaxSize = Vector2.new(280, 1e999) }
					})
				}
			)
		})
	})
end

return SchoolEntryTooltip
