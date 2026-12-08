local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local module2 = require("@luauforge/bundled/fWC")
local module3 = require("@luauforge/bundled/hcQ")

local SPAWN_EFFECT_ASSET_TYPE_ID_STRING = AvatarExperienceCommon.Constants.SPAWN_EFFECT_ASSET_TYPE_ID_STRING

local frozen = table.freeze({ 2, 5, 10, 20, 40, 60, 90 })

local function refetchSpawnEffects()
	module3({ assetTypeIdString = SPAWN_EFFECT_ASSET_TYPE_ID_STRING })
end

local function useSpawnEffectGrantPending(p2, p3)
	local v5 = module2.RobloxSubscriptionSignals.get()
	local v6 = useSignalState(v5.getHasRobloxSubscription)
	local v7 = useSignalState(v5.getGainedRobloxSubscriptionThisSession)
	local state, setState = React.useState(false)
	local v8 = v6 and v7 and p2 and not p3 and not state
	React.useEffect(function()
		if not v8 then
			return nil
		end

		local threads = {}

		for k, duration in frozen do
			table.insert(threads, task.delay(duration, refetchSpawnEffects))
		end

		table.insert(threads, task.delay(100, setState, true))
		return function()
			for k, v9 in threads do
				task.cancel(v9)
			end
		end
	end, { v8 })

	return v8
end

return useSpawnEffectGrantPending
