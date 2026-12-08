local react = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/dependencies").React
local entityType = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/UserList").Enums.EntityType

local useGetPresenceByUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/FriendsCommon").Hooks.useGetPresenceByUserId

local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/DataHydration")
local presenceType = DataHydration.Presence.PresenceEnums.PresenceType

local v5 = DataHydration.Presence.PresenceStore.get()

local v6 = { skipFetch = true }

local function useUserPresence(data)
	react.useEffect(function()
		if data.forceFetchUserPresence > 0 and data.entityType ~= entityType.Contact then
			v5.RefreshPresenceByUserId((tostring(data.userId)))
		end
	end, { data.forceFetchUserPresence, data.userId, data.entityType })

	local v7 = useGetPresenceByUserId(tostring(data.userId), v6)
	return v7 and v7.userPresenceType or presenceType.Offline
end

return useUserPresence
