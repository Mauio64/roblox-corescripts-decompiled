local module = require("@luauforge/deferred/esW")
local module2 = require("@luauforge/deferred/esX")

local module3 = require("@luauforge/deferred/esY")
local module4 = require("@luauforge/deferred/eta")
require("@luauforge/deferred/esJ")

local function recordSchoolVerificationAttempt(p2, p3)
	local fetched = module.fetch({
		method = "POST",
		url = module3.recordAttempt,
		analyticsKey = "school-verification.record-attempt",
		body = { schoolName = p2 },
		network = p3,
		decode = function(p4): boolean
			return true
		end
	})

	return module.asPromise(fetched):catch(function(p4)
		return module2.reject(module4(p4))
	end)
end

return recordSchoolVerificationAttempt
