local module = require("@luauforge/deferred/eAM")
local module2 = require("@luauforge/deferred/eEB")
local module3 = require("@luauforge/deferred/eBz")
local module4 = require("@luauforge/deferred/eBj")

local useGetPresenceByUserId = require("@luauforge/deferred/eEi").Hooks.useGetPresenceByUserId

local v5 = module4.Friends.FriendsStore.get()
local v6 = require("@luauforge/deferred/eEC").FollowingStore.get()
local gameInfoStore = module4.Game.getGameInfoStore(false)

local constants = require("@luauforge/deferred/eCx").Constants
local friendshipOriginSourceType = require("@luauforge/deferred/eBj").Friends.Enums.FriendshipOriginSourceType

local module5 = require("@luauforge/deferred/eEq")
local useFriendRequestContextInfoSource = require("@luauforge/deferred/eED").useFriendRequestContextInfoSource
local friendsRequestsStore = require("@luauforge/deferred/eDY").FriendsRequestsStore

local module6 = require("@luauforge/deferred/eEj")

local module7 = require("@luauforge/deferred/eES")
local module8 = require("@luauforge/deferred/eET")
local module9 = require("@luauforge/deferred/eEr")

local module10 = require("@luauforge/deferred/eEU")

local v7 = { forceFetch = true }

local module11 = require("@luauforge/deferred/eEp")

local contextInfoType = module11.ContextInfoType
local ctaAction = module11.CtaAction

local function FriendRequestRow(props)
	local entity = props.entity

	local v8 = module.useMemo(function()
		return v5.GetFriendshipStatus(entity.id, { skipFetch = true })
	end, { entity.id })
	local v9 = module3.useSignalState(v8 and v8.data)

	local v10 = module9 and v9 == Enum.FriendStatus.Friend
	local v11

	if module10 then
		v11 = useFriendRequestContextInfoSource(entity, v9)
	else
		local v12 = module.useMemo(function()
			return v6.GetIsFollowing(entity.id)
		end, { entity.id })
		local v13 = module3.useSignalState(v12 and v12.data) or false

		local v14 = module.useMemo(function()
			return v6.GetIsFollowed(entity.id)
		end, { entity.id })
		local v15 = module3.useSignalState(v14 and v14.data) or false

		local sourceUniverseId = if entity.sourceUniverseId then tonumber(entity.sourceUniverseId) else nil
		local v16 = if sourceUniverseId and sourceUniverseId ~= 0 then tostring(sourceUniverseId) else nil
		local v17 = module.useMemo(function()
			if v16 then
				return gameInfoStore.getAndFetchGameInfo(v16, function(): boolean
					return true
				end)
			end

			return nil
		end, { v16 })
		local v18 = module.useMemo(function()
			return module2.createComputed(function(p2)
				if v17 then
					return (v17.data(p2))
				end

				return nil
			end)
		end, { v17 })
		local v19 = module3.useSignalState(v18)

		local mutualFriendsIds = entity.mutualFriendsIds
		local v20 = mutualFriendsIds and #mutualFriendsIds or 0
		local name = if v16 then v19 and v19.name else nil

		v11 = module.useMemo(function()
			local v21 = nil

			if module9 and v10 then
				v21 = contextInfoType.NewFriend
			elseif entity.contactName then
				v21 = contextInfoType.HaveContact
			elseif entity.originSourceType == constants.PHONE_CONTACT_IMPORTER then
				v21 = contextInfoType.FromCI
			elseif entity.originSourceType == friendshipOriginSourceType.QrCode then
				v21 = contextInfoType.FromQR
			elseif module5 and entity.originSourceType == friendshipOriginSourceType.SchoolMemberList then
				v21 = contextInfoType.SchoolMemberList
			elseif v20 > 0 then
				v21 = contextInfoType.MutualFriends
			elseif name == nil then
				if v13 then
					v21 = contextInfoType.FollowingUser
				elseif v15 then
					v21 = contextInfoType.FollowingMe
				end
			else
				v21 = contextInfoType.FromExperience
			end

			local v23 = if v21 == contextInfoType.MutualFriends then v20 else nil

			local v24 = if v21 == contextInfoType.HaveContact then entity.contactName else nil
			local v25 = if v21 == contextInfoType.FromExperience then name else nil
			return {
				type = v21,
				mutualFriendsCount = v23,
				contactName = v24,
				sentFromExperienceName = v25
			}
		end, { entity.contactName, entity.originSourceType, v20, name, v13, v15, v10 })
	end

	local v12 = if module8 then useGetPresenceByUserId(entity.id, v7) else nil

	local v13 = module.useCallback(function()
		friendsRequestsStore.get().removeFriendRequestByUserId(entity.id)
	end, { entity.id })

	local v14 = module.useMemo(function()
		local v15 = v9 or Enum.FriendStatus.FriendRequestReceived

		if v15 == Enum.FriendStatus.FriendRequestReceived then
			return {
				{ actionEnum = ctaAction.DeclineFriendRequest, onSuccessCallback = v13 },
				{
					actionEnum = ctaAction.AcceptFriendRequest,
					onSuccessCallback = if not module7 then v13 else nil
				}
			}
		elseif v15 == Enum.FriendStatus.Friend then
			return {
				{ actionEnum = ctaAction.ViewProfile }
			}
		else
			return {}
		end
	end, { v9, v13 })

	return module.createElement(module6, {
		isFriendRequest = true,
		user = entity,
		createRow = props.createRow,
		position = props.position,
		layoutOrder = props.layoutOrder,
		size = props.size,
		selected = props.selected,
		impressionsTag = props.impressionsTag,
		isContact = false,
		friendStatus = v9,
		presence = v12,
		isUnseen = not (module9 and v10) and entity.isUnseen,
		contextInfo = v11,
		ctaActions = v14
	})
end

return FriendRequestRow
