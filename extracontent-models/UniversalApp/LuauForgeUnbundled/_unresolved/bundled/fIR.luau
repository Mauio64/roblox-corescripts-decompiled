local module = require("@luauforge/bundled/dMt")
local module2 = require("@luauforge/bundled/dGN")
local module3 = require("@luauforge/bundled/fIS")
local module4 = require("@luauforge/bundled/epT")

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
