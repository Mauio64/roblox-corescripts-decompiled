require("@luauforge/bundled/dIb")
local createSessionScopedSignal = require("@luauforge/bundled/dId").createSessionScopedSignal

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
