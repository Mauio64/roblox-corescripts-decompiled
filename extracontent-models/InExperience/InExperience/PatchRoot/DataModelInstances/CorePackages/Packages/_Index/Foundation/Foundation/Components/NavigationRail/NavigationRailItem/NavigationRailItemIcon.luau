local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local BuilderIcons = require(parent.BuilderIcons)
local React = require(parent.React)

local AccessoryType = require(Foundation.Enums.AccessoryType)
local Avatar = require(Foundation.Components.Avatar)
local AvatarSize = require(Foundation.Enums.AvatarSize)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local Icon = require(Foundation.Components.Icon)
require(Foundation.Enums.IconSize)
local Image = require(Foundation.Components.Image)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
require(Foundation.Components.Types)
local iconMigrationUtils = require(Foundation.Utility.iconMigrationUtils)

local IconVariant = BuilderIcons.IconVariant

local v = { isIconSize = true, colorNamespace = ColorNamespace.Color }

local function NavigationRailItemIcon(props)
	local icon = props.icon
	local name = nil
	local variant = nil

	if typeof(icon) == "table" then
		if icon.type == "Image" then
			return React.createElement(Image, {
				Image = icon.image,
				ScaleType = Enum.ScaleType.Crop,
				tag = "size-600-600 radius-small",
				testId = props.testId
			})
		end

		if icon.type == AccessoryType.Avatar then
			return React.createElement(PresentationContext.Provider, { value = v }, {
				Avatar = React.createElement(Avatar, {
					userId = icon.userId,
					size = AvatarSize.Large,
					testId = props.testId
				})
			})
		end

		name = icon.name
		variant = icon.variant
	elseif typeof(icon) == "string" then
		name = icon
	end

	if name == nil then
		return nil
	end

	local createElement = React.createElement

	if not variant then
		if props.isActive and iconMigrationUtils.isBuilderOrMigratedIcon(name) then
			variant = IconVariant.Filled
		else
			variant = nil
		end
	end

	return createElement(Icon, {
		name = name,
		variant = variant,
		size = props.size,
		style = props.style,
		testId = props.testId
	})
end

return NavigationRailItemIcon
