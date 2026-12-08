local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/ean")
local module2 = require("@luauforge/bundled/eao")

local function MeTabBadgeIcon(props)
	local v5 = module2()

	React.useEffect(function()
		if props.isChecked then
			v5.dismiss()
		end
	end, { props.isChecked, v5.dismiss })

	local v6 = if props.renderIcon then props.renderIcon(props.isChecked, props.controlState) else nil

	return React.createElement(module, { icon = v6, showBadge = v5.showBadge })
end

return React.memo(MeTabBadgeIcon)
