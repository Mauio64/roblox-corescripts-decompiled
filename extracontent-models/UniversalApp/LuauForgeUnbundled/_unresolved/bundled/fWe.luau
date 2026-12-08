local module = require("@luauforge/bundled/fWf")

return function(object)
	if module() then
		return object:getSystemTheme()
	end

	return object:getSystemThemeAsync()
end
