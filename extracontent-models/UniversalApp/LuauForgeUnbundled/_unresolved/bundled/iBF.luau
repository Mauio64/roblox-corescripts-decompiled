local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local module = require("@luauforge/bundled/fKG")

local useContactImporterConfiguration = require("@luauforge/bundled/cwB").Utils.useContactImporterConfiguration
local module2 = require("@luauforge/bundled/iBG")
return function(p2)
	local v5 = module2()
	local v6 = useContactImporterConfiguration(p2)
	local v7 = useDispatch()

	return function()
		if v6.shouldShowContactImporterModal then
			v5()
		else
			v7(module())
		end
	end
end
