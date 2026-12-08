require("@luauforge/bundled/dLc")
local createSessionScopedSignal = require("@luauforge/bundled/dLe").createSessionScopedSignal

return function()
	local sessionScopedSignal, v5 = createSessionScopedSignal("")

	return {
		getCountryCode = sessionScopedSignal,
		setCountryCode = v5,
		reset = function()
			v5("")
		end
	}
end
