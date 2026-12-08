local parent = script.Parent.Parent.Parent
local dependencies = require(parent.dependencies)
local parent2 = parent.Parent

local react = dependencies.React
local UserList = require(parent2.UserList)

local EntityType = UserList.Enums.EntityType

local FriendsCommon = require(parent2.FriendsCommon)
local useGetPresenceByUserId = FriendsCommon.Hooks.useGetPresenceByUserId

local DataHydration = require(parent2.DataHydration)
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType

local v = DataHydration.Presence.PresenceStore.get()

local v2 = { skipFetch = true }

local function useUserPresence(data)
	react.useEffect(function()
		if data.forceFetchUserPresence > 0 and data.entityType ~= EntityType.Contact then
			v.RefreshPresenceByUserId((tostring(data.userId)))
		end
	end, { data.forceFetchUserPresence, data.userId, data.entityType })

	local v3 = useGetPresenceByUserId(tostring(data.userId), v2)
	return v3 and v3.userPresenceType or PresenceType.Offline
end

return useUserPresence
