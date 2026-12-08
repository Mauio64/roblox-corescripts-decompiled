local module = require("@luauforge/deferred/eCI")

local ampApiProvider = require("@luauforge/deferred/eDl").AmpApiProvider
local accessResponseEnum = require("@luauforge/deferred/eDl").AmpEnums.AccessResponseEnum

local function useCanAccessSchools()
	local state, setState = module.useState(nil)

	module.useEffect(function()
		local success, result = pcall(function()
			return ampApiProvider.upsellFeatureAccess(
				"CanAccessSchools",
				{},
				"connection_graph_core/ConnectionGraphSchools"
			)
		end)

		if not success then
			setState(false)
		elseif not result then
			setState(false)
		elseif result.access == accessResponseEnum.Granted then
			setState(true)
		else
			setState(false)
		end
	end, {})

	return state
end

return useCanAccessSchools
