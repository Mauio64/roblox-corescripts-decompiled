local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local module = require("@luauforge/bundled/eas")

local module2 = require("@luauforge/bundled/eat")

local useSignalState = SignalsReact.useSignalState

local function useBuildTabBadge()
	local unreadStore = module.getUnreadStore(false)
	local summary = unreadStore.getSummary()
	local v5 = useSignalState(summary.data)
	local v6 = useSignalState(summary.status)
	local v7 = useSignalState(unreadStore.getAccountGeneration)

	local state, setState = React.useState(0)
	React.useEffect(function()
		unreadStore.getAndFetchSummary()

		if v6 ~= "Failed" then
			return nil
		end

		local thread = task.delay(60, function()
			unreadStore.refreshSummary()
			setState(function(p2)
				return p2 + 1
			end)
		end)
		return function()
			task.cancel(thread)
		end
	end, { unreadStore, v6, v7, state })

	local v8 = module2().useActiveTarget()
	local universeId = if v8 ~= nil then v8.universeId else nil
	local category = unreadStore.getCategory("game")
	local v9 = useSignalState(category.data)
	local v10 = useSignalState(category.status)
	local v11 = not (v5 == nil) and v5.hasUnreadGames

	if v11 and universeId ~= nil then
		v11 = false

		if v10 == "Ready" and v9 ~= nil then
			for k, entry in v9.entries do
				if entry.universeId ~= tostring(universeId) then
					v11 = true
					break
				end
			end
		end
	end

	return {
		showBadge = v6 == "Ready" and v5 ~= nil and (v11 or v5.hasUnreadPlaytests)
	}
end

return useBuildTabBadge
