local module = require("@luauforge/deferred/eCY")
local module2 = require("@luauforge/deferred/eCZ")

local module3 = require("@luauforge/deferred/eDa")
local module4 = require("@luauforge/deferred/eDc")
require("@luauforge/deferred/eCL")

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
