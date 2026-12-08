local module = require("@luauforge/deferred/eDl")
local module2 = require("@luauforge/deferred/eCZ")

require("@luauforge/deferred/eCL")

local accessResponseEnum = module.AmpEnums.AccessResponseEnum

local function getCollegeCopyAccess()
	return module2.new(function(callback, callback2)
		local success, result = pcall(function()
			return module.AmpApiProvider.upsellFeatureAccess(
				"IsSchoolsCollegeUser",
				{},
				"connection_graph_core/ConnectionGraphSchools"
			)
		end)

		if success and result ~= nil and result.access ~= accessResponseEnum.Error then
			callback(result.access == accessResponseEnum.Granted)
		else
			callback2("Failed to evaluate IsSchoolsCollegeUser")
		end
	end)
end

return getCollegeCopyAccess
