local appNotificationService = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactServiceTags").AppNotificationService

local convertPresenceEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Utils/convertPresenceEnum")
local presenceType = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Rodux/Presence").Enums.PresenceType
local useProfileWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileWrapperContext")
local refreshProfilePlatformUserInfo = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Networking/refreshProfilePlatformUserInfo")
local refreshProfilePlatformActionInfo = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Networking/refreshProfilePlatformActionInfo")
local useActionsComponentRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useActionsComponentRequest")

local FFlagProfilePlatformRefreshActionsRespectPolicies = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfilePlatformRefreshActionsRespectPolicies")
local robloxEventReceiver = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RealtimeDelivery").RobloxEventReceiver
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local RobloxAppHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppHooks")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactUtils")
local useLocalUserId = RobloxAppHooks.useLocalUserId
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useRoactService = RobloxAppHooks.useRoactService
local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")
local useGetPresenceByUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/FriendsCommon").Hooks.useGetPresenceByUserId

local v5 = { skipFetch = true }

return function()
	local v6 = useProfileWrapperContext()
	local v7 = useRoactService(appNotificationService)
	local v8 = React.useMemo(function()
		return robloxEventReceiver.new(v7)
	end, { v7 })
	local v9 = useDispatch()
	local v10 = useLocalUserId()
	local profileId = v6.profileId
	local profileType = v6.profileType

	local v11 = if FFlagProfilePlatformRefreshActionsRespectPolicies then useActionsComponentRequest() else nil

	local v12 = useGetPresenceByUserId(profileId, v5)

	local v14 = if v12 then v12.userPresenceType else presenceType.Offline
	local v15 = if v12 and v12.universeId ~= "" then tonumber(v12.universeId) else nil
	local v16 = convertPresenceEnum(v14, v15)

	local ref = React.useRef(v16)
	local function fn()
		if profileType ~= Enums.ProfileTypes.User then
			return
		end

		if ref.current ~= v16 then
			if ref.current == Enums.PresenceTypes.InGame or v16 == Enums.PresenceTypes.InGame then
				v9(refreshProfilePlatformActionInfo(profileId, v11))
			end

			ref.current = v16
		end
	end

	React.useEffect(fn, {
		v16,
		v9,
		profileId,
		profileType,
		if FFlagProfilePlatformRefreshActionsRespectPolicies then v11 else nil
	})

	React.useEffect(function()
		if profileType ~= Enums.ProfileTypes.User then
			return
		end

		local v20 = v8:observeEvent("UserProfileNotifications", function(p2)
			local vieweeUserId = tostring(p2.VieweeUserId)
			local kind = p2.Type

			if
				profileId == vieweeUserId
				and (kind == Enums.NameTypes.DisplayName or kind == Enums.NameTypes.Alias or kind == Enums.NameTypes.Username)
			then
				v9(refreshProfilePlatformUserInfo(vieweeUserId))
			end
		end)

		return function()
			v20:disconnect()
		end
	end, { v8, v9, profileId, profileType })

	local function fn2()
		if profileType ~= Enums.ProfileTypes.User then
			return
		end

		local v20 = v8:observeEvent("FriendshipNotifications", function(p2)
			local v21

			if tostring(v10) == tostring(p2.EventArgs.UserId1) then
				v21 = tostring(p2.EventArgs.UserId2)
			else
				v21 = tostring(p2.EventArgs.UserId1)
			end

			if profileId == v21 then
				v9(refreshProfilePlatformActionInfo(profileId, v11))
			end
		end)

		return function()
			v20:disconnect()
		end
	end

	React.useEffect(fn2, {
		v8,
		v9,
		profileId,
		v10,
		profileType,
		if FFlagProfilePlatformRefreshActionsRespectPolicies then v11 else nil
	})

	local function fn3()
		if profileType ~= Enums.ProfileTypes.User then
			return
		end

		local v22 = v8:observeEvent("TrustedConnectionNotifications", function(p2)
			local v23 = if tostring(v10) == tostring(p2.Actor) then tostring(p2.Target) else tostring(p2.Actor)

			if profileId == v23 then
				v9(refreshProfilePlatformActionInfo(profileId, v11))
			end
		end)

		return function()
			v22:disconnect()
		end
	end

	React.useEffect(fn3, {
		v8,
		v9,
		profileId,
		v10,
		profileType,
		if FFlagProfilePlatformRefreshActionsRespectPolicies then v11 else nil
	})
end
