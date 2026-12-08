local module = require("@luauforge/deferred/eAM")

local useSignalProfileInsightsByUserId = require("@luauforge/deferred/eEh").useSignalProfileInsightsByUserId
local useGetPresenceByUserId = require("@luauforge/deferred/eEi").Hooks.useGetPresenceByUserId

local module2 = require("@luauforge/deferred/eEj")

local module3 = require("@luauforge/deferred/eEx")

local module4 = require("@luauforge/deferred/eEp")
local contextInfoType = module4.ContextInfoType
local ctaAction = module4.CtaAction

local v5 = { forceFetch = true }

local function TrustedFriendRequestRow(props)
	local entity = props.entity

	local v6, v7 = useSignalProfileInsightsByUserId({
		userId = entity.id,
		rankingStrategy = "tc_info_boost",
		skipFetch = false
	})

	local mutualFriends = v6 and v6.mutualFriends
	local v8 = mutualFriends and #mutualFriends or 0

	local v9 = if module3 then useGetPresenceByUserId(entity.id, v5) else nil

	local v10 = module.useMemo(function()
		if v7 then
			return { type = contextInfoType.Loading }
		end

		if v8 > 0 then
			return { type = contextInfoType.MutualFriends, mutualFriendsCount = v8 }
		end

		return nil
	end, { v7, v8 })

	local v11 = module.useMemo(function()
		return {
			{ actionEnum = ctaAction.IgnoreTrustedFriendRequest },
			{ actionEnum = ctaAction.AcceptTrustedFriendRequest }
		}
	end, {})

	return module.createElement(module2, {
		isTrustedFriendRequest = true,
		user = entity,
		createRow = props.createRow,
		position = props.position,
		selected = props.selected,
		impressionsTag = props.impressionsTag,
		isContact = false,
		friendStatus = nil,
		presence = v9,
		isUnseen = entity.isUnseen,
		contextInfo = v10,
		ctaActions = v11
	})
end

return TrustedFriendRequestRow
