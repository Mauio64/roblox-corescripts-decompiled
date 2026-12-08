local module = require("@luauforge/bundled/ekH")
local module2 = require("@luauforge/bundled/emh")
local module3 = require("@luauforge/bundled/emq")
require("@luauforge/bundled/emg")

local module4 = require("@luauforge/bundled/emr")
local module5 = require("@luauforge/bundled/emE")

local iconButton = module3.App.Button.IconButton
local iconSize = module3.App.ImageSet.Enum.IconSize
local images = module3.App.ImageSet.Images

local iconsactionsadjustsByThreeSlidersHorizontal = {
	ThreeSlidersHorizontal = images["icons/actions/adjust"],
	[module2.Enums.IconName.ThreeSlidersHorizontal] = images["icons/actions/adjust"]
}

local vector2 = Vector2.new(0, 1)
local udim = UDim2.new(0.5, 0, 0.5, 4)

local function LegacyMenuButton(props)
	local button = props.button
	local v5 = iconsactionsadjustsByThreeSlidersHorizontal[button.icon]

	local element = module.createElement(module5, {
		AnchorPoint = vector2,
		Position = udim,
		badgeCount = button.badgeCount
	})

	if v5 == nil then
		return module.createElement("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.fromScale(0, 0.5),
			Size = UDim2.fromOffset(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
			BackgroundTransparency = 1,
			LayoutOrder = props.layoutOrder
		}, {
			IconButton = module.createElement(module2.IconButton, {
				icon = {
					name = button.icon,
					variant = button.iconVariant or module2.Enums.IconVariant.Regular
				},
				size = module2.Enums.InputSize.XSmall,
				isDisabled = button.isDisabled,
				onActivated = button.onActivated,
				testId = props.testId
			}),
			NotificationBadge = element
		})
	end

	return module.createElement(iconButton, {
		anchorPoint = Vector2.new(0, 0.5),
		position = UDim2.fromScale(0, 0.5),
		size = UDim2.fromOffset(module4.BUTTON_ICON_SIZE, module4.BUTTON_ICON_SIZE),
		iconSize = iconSize.Medium,
		icon = v5,
		isDisabled = button.isDisabled,
		onActivated = button.onActivated,
		layoutOrder = props.layoutOrder
	}, { NotificationBadge = element })
end

return LegacyMenuButton
