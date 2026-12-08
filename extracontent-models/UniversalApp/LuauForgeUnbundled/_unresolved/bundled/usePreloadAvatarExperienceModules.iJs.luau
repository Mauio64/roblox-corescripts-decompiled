local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/iJt")
local module2 = require("@luauforge/bundled/iJu")

local defineFastInt = game:DefineFastInt("AXPreloadModulesDelaySeconds", 2)

local function usePreloadAvatarExperienceModules()
	local v5 = module()

	React.useEffect(function()
		if v5 then
			return module2(defineFastInt)
		end

		return nil
	end, { v5 })
end

return usePreloadAvatarExperienceModules
