local parent = script:FindFirstAncestor("AvatarSwitcher").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local SharedFlags = require(parent.SharedFlags)
local FFlagAlignSideSheetWindowCloseRight = SharedFlags.FFlagAlignSideSheetWindowCloseRight

local function TopBar(p)
	local v = useLocalization({ headerText = "Feature.AvatarSwitcher.Heading.SwitchAvatar" })

	local createElement = React.createElement
	local view = Foundation.View
	local closeButton

	if not (FFlagAlignSideSheetWindowCloseRight and p.hideClose) then
		closeButton = React.createElement(Foundation.Image, {
			tag = "size-600 radius-small",
			Image = "icons/navigation/close",
			onActivated = p.onClose,
			LayoutOrder = FFlagAlignSideSheetWindowCloseRight and 2 or nil
		})
	end

	return (createElement(view, {
		tag = {
			["row flex-x-between align-y-center gap-medium size-full-1200 padding-x-medium"] = FFlagAlignSideSheetWindowCloseRight,
			["row align-y-center gap-medium size-full-1200 padding-x-medium"] = not FFlagAlignSideSheetWindowCloseRight
		}
	}, {
		CloseButton = closeButton,
		HeaderText = React.createElement(Foundation.Text, {
			tag = "auto-x text-title-large",
			Text = v.headerText,
			LayoutOrder = FFlagAlignSideSheetWindowCloseRight and 1 or 2
		})
	}))
end

return TopBar
