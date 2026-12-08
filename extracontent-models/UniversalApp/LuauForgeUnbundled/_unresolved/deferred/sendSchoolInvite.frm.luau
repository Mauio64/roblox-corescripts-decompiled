local module = require("@luauforge/deferred/eCY")
local module2 = require("@luauforge/deferred/eCZ")

local module3 = require("@luauforge/deferred/eDa")
local module4 = require("@luauforge/deferred/eDc")
require("@luauforge/deferred/eCL")

local function sendSchoolInvite(p2, p3)
	local fetched = module.fetch({
		method = "POST",
		url = module3.invite,
		analyticsKey = "school-verification.send-invite",
		body = { targetUserId = tonumber(p2) },
		network = p3,
		decode = function(p4): nil
			return nil
		end
	})

	return module.asPromise(fetched):catch(function(p4)
		return module2.reject(module4(p4))
	end)
end

return sendSchoolInvite
