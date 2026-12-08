local module = require("@luauforge/bundled/dPm")
local module2 = require("@luauforge/bundled/dJS")
local module3 = require("@luauforge/bundled/fOB")
local module4 = require("@luauforge/bundled/eAc")

return function(onClose)
	module2.isTypeOrNil(onClose, "function", "onClose")

	return module4({
		name = module.SettingsSubPage,
		detail = module3.static.settings.security(),
		extraProps = {
			titleKey = "Feature.AccountSettings.Heading.Tab.Security",
			onClose = onClose
		}
	})
end
