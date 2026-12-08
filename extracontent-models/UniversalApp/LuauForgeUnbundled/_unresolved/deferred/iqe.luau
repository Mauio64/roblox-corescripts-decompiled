local module = require("@luauforge/bundled/ene")
local HttpService = game:GetService("HttpService")

local module2 = require("@luauforge/bundled/dJT")

return function(callback, p2)
	module2.isType(
		p2,
		"boolean",
		"PostAgeVerificationOptOutCheckbox request expects showOverlay to be a boolean"
	)

	return callback(string.format("%s/v1/settings/verify/show-overlay", module.VOICE_URL), "POST", {
		postBody = HttpService:JSONEncode({ showOverlay = p2 })
	})
end
