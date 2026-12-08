local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local ixpServiceWrapper = require("@luauforge/bundled/fNf").IXPServiceWrapper

local function useFlagLinkedLayerExposure(p2, p3)
	local v5 = p3 ~= false
	React.useEffect(function()
		if v5 then
			ixpServiceWrapper:LogFlagLinkedUserLayerExposure(p2)
		end
	end, { p2, v5 })
end

return useFlagLinkedLayerExposure
