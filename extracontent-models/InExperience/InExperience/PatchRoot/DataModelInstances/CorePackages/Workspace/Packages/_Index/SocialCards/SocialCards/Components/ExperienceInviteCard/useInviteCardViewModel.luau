local parent = script.Parent
local parent2 = parent:FindFirstAncestor("SocialCards").Parent

local React = require(parent2.React)
local Signals = require(parent2.Signals)
local SignalsReact = require(parent2.SignalsReact)
local GameGetGameInfoStore = require(parent2.DataHydration.GameGetGameInfoStore)
local GameGetPlayabilityStore = require(parent2.DataHydration.GameGetPlayabilityStore)
local Localization = require(parent2.Localization)
local LuauPolyfill = require(parent2.LuauPolyfill)
local trim = LuauPolyfill.String.trim

local InviteTypes = require(parent.InviteTypes)
local joinInvite = require(parent.joinInvite)
local resolveInviteLink = require(parent.resolveInviteLink)

local InviteCardStatus = InviteTypes.InviteCardStatus
local useLocalization = Localization.Hooks.useLocalization
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState

local function getFirstLine(description: string?) -- 1 equivalent call inferred from this helper
	if description == nil then
		return ""
	end

	return trim(string.match(trim(description), "^[^\r\n]*") or "")
end

local function isSameExperience(data, data2): boolean
	return data.status == data2.status
		and data.name == data2.name
		and data.description == data2.description
		and data.rootPlaceId == data2.rootPlaceId
end

local function isSamePlayability(p, p2): boolean
	return p.isPlayable == p2.isPlayable and p.isLoading == p2.isLoading
end

local function isPartialEntry(p): boolean -- 2 equivalent calls inferred from this helper
	return p ~= nil and p.rootPlaceId == nil and not p.isUnavailable
end

local function createGetters(callback)
	local universeId = Signals.createComputed(function(p)
		return callback(p).universeId
	end)

	local set = {}

	local experience = Signals.createComputed(function(p)
		local v = universeId(p)
		local fetchGameInfo = GameGetGameInfoStore(p).getAndFetchGameInfo(v, function(p2): boolean
			if isPartialEntry(p2) and not set[v] then -- inferred equivalent call
				set[v] = true
				return true
			end

			return false
		end)

		local data = fetchGameInfo.data(p)

		if data and not data.isUnavailable and data.rootPlaceId then
			return {
				status = InviteCardStatus.Ready,
				name = data.name or "",
				description = getFirstLine(data.description), -- inferred equivalent call
				rootPlaceId = data.rootPlaceId
			}
		else
			local status = fetchGameInfo.status(p)
			local v2

			if data == nil then
				v2 = status == "NotReady"
			else
				v2 = isPartialEntry(data) and status ~= "Failed" -- inferred equivalent call
			end

			local status2

			if v2 then
				status2 = InviteCardStatus.Loading
			else
				status2 = InviteCardStatus.Unavailable
			end

			return { status = status2, name = "", description = "" }
		end
	end, isSameExperience)

	local computed = Signals.createComputed(function(p)
		local fetchPlayability = GameGetPlayabilityStore(p).getAndFetchPlayability(universeId(p))
		local data = fetchPlayability.data(p)
		return {
			isPlayable = data ~= nil and data.isPlayable,
			isLoading = data == nil and fetchPlayability.status(p) == "NotReady"
		}
	end, isSamePlayability)

	return {
		universeId = universeId,
		experience = experience,
		status = Signals.createComputed(function(p)
			local v = experience(p)
			local isLoading = computed(p).isLoading

			if v.status == InviteCardStatus.Ready and isLoading then
				return InviteCardStatus.Loading
			end

			return v.status
		end),
		canJoin = Signals.createComputed(function(p)
			return computed(p).isPlayable
		end)
	}
end

local function useInviteCardViewModel(callback, conversationId: string?)
	local v = useLocalization({
		unavailable = "Feature.Chat.Label.Unavailable",
		join = "Common.VisitGame.Label.Play"
	})

	local v2 = React.useMemo(function()
		return createGetters(callback)
	end, { callback })
	local ref = React.useRef(false)

	local v3 = React.useMemo(function()
		return {
			thumbnail = Signals.createComputed(function(p)
				return string.format("rbxthumb://type=GameIcon&id=%s&w=512&h=512", v2.universeId(p))
			end),
			title = Signals.createComputed(function(p)
				local experience = v2.experience(p)

				if experience.status == InviteCardStatus.Unavailable then
					return v.unavailable
				end

				return experience.name
			end),
			description = Signals.createComputed(function(p)
				return v2.experience(p).description
			end)
		}
	end, { v2, v.unavailable })

	local status = useSignalState(v2.status)
	local v4 = useSignalState(v2.canJoin)
	local thumbnail = useSignalBinding(v3.thumbnail)
	local title = useSignalBinding(v3.title)
	local description = useSignalBinding(v3.description)

	local onJoin = React.useCallback(function()
		local rootPlaceId = v2.experience(false).rootPlaceId

		if rootPlaceId == nil or ref.current then
			return
		end

		local v5 = callback(false)
		local v6 = {
			universeId = v5.universeId,
			rootPlaceId = rootPlaceId,
			conversationId = conversationId
		}

		if v5.shareLinkId == nil then
			joinInvite({ placeId = rootPlaceId }, v6)
			return
		end

		ref.current = true
		local v7 = { universeId = v5.universeId, rootPlaceId = rootPlaceId }
		resolveInviteLink(v5.shareLinkId, v7):andThen(function(p)
			ref.current = false
			joinInvite(p or { placeId = rootPlaceId }, v6)
		end)
	end, { callback, v2, conversationId })

	local v5 = {
		status = status,
		thumbnail = thumbnail,
		title = title,
		description = description,
		joinText = v.join,
		onJoin = 0
	}

	if not v4 then
		onJoin = nil
	end

	v5.onJoin = onJoin
	return v5
end

return useInviteCardViewModel
