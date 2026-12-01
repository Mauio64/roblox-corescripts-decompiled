local HttpService = game:GetService("HttpService")
local url = require("@luauforge/bundled/gwP").Url
require("@luauforge/bundled/gwP")

require("@luauforge/bundled/gwt")

function LUAUFORGE_MODULE_GLOBALS_gxQ_getDisableTwoStepMethodUrl()
	return string.format("%saccount-recovery-service/v1/disable-two-step-method", url.APIS_URL)
end

return function(callback, p2)
	local jsonEncode = HttpService:JSONEncode(p2)
	return callback(LUAUFORGE_MODULE_GLOBALS_gxQ_getDisableTwoStepMethodUrl(), "POST", {
		postBody = jsonEncode
	})
end
