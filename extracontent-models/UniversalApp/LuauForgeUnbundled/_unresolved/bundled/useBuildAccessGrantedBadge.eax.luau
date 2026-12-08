local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local UniversalAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy")
local localUserIdStore = require("@luauforge/bundled/eay").LocalUserIdStore

local module2 = require("@luauforge/bundled/eaz")
local module3 = require("@luauforge/bundled/dZX")

local function useBuildAccessGrantedBadge(p2)
	local v5 = module2()
	local v6 = SignalsReact.useSignalState(v5.getHadNoBuildAccess)

	local v7 = SignalsReact.useSignalState(localUserIdStore.getCurrentUserId)
	local v8 = UniversalAppPolicy.useAppPolicy(function(p3): boolean
		return not p3.getCanViewBuildComingSoon()
	end)
	local v9 = not v8 or not p2 and v6
	local v10 = v8 and v6 and not p2
	local ref = React.useRef(false)

	React.useEffect(function()
		if v10 and not ref.current then
			module3("TAB_ACCESS_DOT_IMPRESSION", {})
		end

		if v9 ~= v6 then
			if ref.current then
				module3("TAB_ACCESS_DOT_CLEARED", {})
			end

			v5.setHadNoBuildAccess(v9)
		end

		ref.current = v10
	end, { v5, v7, v10, v6, v9 })

	return v10
end

return useBuildAccessGrantedBadge
