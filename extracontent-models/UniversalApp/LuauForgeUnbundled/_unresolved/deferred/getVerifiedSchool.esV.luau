local module = require("@luauforge/deferred/esW")
local module2 = require("@luauforge/deferred/esX")

local module3 = require("@luauforge/deferred/esY")
local module4 = require("@luauforge/deferred/eta")
local module5 = require("@luauforge/deferred/etb")
require("@luauforge/deferred/esJ")

local function getVerifiedSchool(p2)
	local fetched = module.fetch({
		method = "GET",
		url = module3.school,
		analyticsKey = "school-verification.get-school",
		network = p2,
		decode = function(p3)
			if typeof(p3) == "table" and p3.groupId ~= nil then
				return module5.decodeVerifiedSchool(p3)
			end

			return nil
		end
	})

	return module.asPromise(fetched):catch(function(p3)
		return module2.reject(module4(p3))
	end)
end

return getVerifiedSchool
