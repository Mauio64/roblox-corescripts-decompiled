local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/SignalsReact")
local GameGetGameInfoStore = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/DataHydration/GameGetGameInfoStore")
local GameGetPlayabilityStore = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/DataHydration/GameGetPlayabilityStore")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Localization")
local trim = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/LuauPolyfill").String.trim

local InviteTypes = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/InviteTypes")
local joinInvite = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/joinInvite")
local resolveInviteLink = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/resolveInviteLink")

local inviteCardStatus = InviteTypes.InviteCardStatus
local useLocalization = Localization.Hooks.useLocalization
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState

local function getFirstLine(p2)
	if p2 == nil then
		return ""
	end

	return trim(string.match(trim(p2), "^[^\r\n]*") or "")
end

local function isSameExperience(data, data2): boolean
	return data.status == data2.status
		and data.name == data2.name
		and data.description == data2.description
		and data.rootPlaceId == data2.rootPlaceId
end

local function isSamePlayability(p2, p3): boolean
	return p2.isPlayable == p3.isPlayable and p2.isLoading == p3.isLoading
end

local function isPartialEntry(p2): boolean
	return p2 ~= nil and p2.rootPlaceId == nil and not p2.isUnavailable
end

local function createGetters(callback)
	local computed = Signals.createComputed(function(p2)
		return callback(p2).universeId
	end)

	local set = {}

	local computed2 = Signals.createComputed(function(p2)
		local v5 = computed(p2)
		local fetchGameInfo = GameGetGameInfoStore(p2).getAndFetchGameInfo(v5, function(p3): boolean
			local v6 = not (p3 == nil or p3.rootPlaceId ~= nil) and not p3.isUnavailable

			if v6 and not set[v5] then
				set[v5] = true
				return true
			end

			return false
		end)

		local data = fetchGameInfo.data(p2)

		if data and not data.isUnavailable and data.rootPlaceId then
			local v6 = {
				status = inviteCardStatus.Ready,
				name = data.name or "",
				description = 0,
				rootPlaceId = 0
			}
			local description = data.description
			v6.description = description == nil and ""
				or trim(string.match(trim(description), "^[^\r\n]*") or "")
			v6.rootPlaceId = data.rootPlaceId
			return v6
		else
			local status = fetchGameInfo.status(p2)
			local v6

			if data == nil then
				v6 = status == "NotReady"
			else
				v6 = data ~= nil
					and data.rootPlaceId == nil
					and not data.isUnavailable
					and status ~= "Failed"
			end

			local v8 = if v6 then inviteCardStatus.Loading else inviteCardStatus.Unavailable
			return { status = v8, name = "", description = "" }
		end
	end, isSameExperience)

	local computed3 = Signals.createComputed(function(p2)
		local fetchPlayability = GameGetPlayabilityStore(p2).getAndFetchPlayability(computed(p2))
		local data = fetchPlayability.data(p2)
		return {
			isPlayable = data ~= nil and data.isPlayable,
			isLoading = data == nil and fetchPlayability.status(p2) == "NotReady"
		}
	end, isSamePlayability)

	return {
		universeId = computed,
		experience = computed2,
		status = Signals.createComputed(function(p2)
			local v5 = computed2(p2)
			local isLoading = computed3(p2).isLoading

			if v5.status == inviteCardStatus.Ready and isLoading then
				return inviteCardStatus.Loading
			end

			return v5.status
		end),
		canJoin = Signals.createComputed(function(p2)
			return computed3(p2).isPlayable
		end)
	}
end

local function useInviteCardViewModel(callback, p2)
	local v5 = useLocalization({
		unavailable = "Feature.Chat.Label.Unavailable",
		join = "Common.VisitGame.Label.Play"
	})

	local v6 = React.useMemo(function()
		return createGetters(callback)
	end, { callback })
	local ref = React.useRef(false)

	local v7 = React.useMemo(function()
		return {
			thumbnail = Signals.createComputed(function(p3)
				return string.format("rbxthumb://type=GameIcon&id=%s&w=512&h=512", v6.universeId(p3))
			end),
			title = Signals.createComputed(function(p3)
				local experience = v6.experience(p3)

				if experience.status == inviteCardStatus.Unavailable then
					return v5.unavailable
				end

				return experience.name
			end),
			description = Signals.createComputed(function(p3)
				return v6.experience(p3).description
			end)
		}
	end, { v6, v5.unavailable })

	local v8 = useSignalState(v6.status)
	local v9 = useSignalState(v6.canJoin)
	local v10 = useSignalBinding(v7.thumbnail)
	local v11 = useSignalBinding(v7.title)
	local v12 = useSignalBinding(v7.description)

	local v13 = React.useCallback(function()
		local rootPlaceId = v6.experience(false).rootPlaceId

		if rootPlaceId == nil or ref.current then
			return
		end

		local v14 = callback(false)
		local v15 = {
			universeId = v14.universeId,
			rootPlaceId = rootPlaceId,
			conversationId = p2
		}

		if v14.shareLinkId == nil then
			joinInvite({ placeId = rootPlaceId }, v15)
			return
		end

		ref.current = true
		local v16 = { universeId = v14.universeId, rootPlaceId = rootPlaceId }
		resolveInviteLink(v14.shareLinkId, v16):andThen(function(p3)
			ref.current = false
			joinInvite(p3 or { placeId = rootPlaceId }, v15)
		end)
	end, { callback, v6, p2 })

	local v14 = {
		status = v8,
		thumbnail = v10,
		title = v11,
		description = v12,
		joinText = v5.join,
		onJoin = 0
	}

	if not v9 then
		v13 = nil
	end

	v14.onJoin = v13
	return v14
end

return useInviteCardViewModel
