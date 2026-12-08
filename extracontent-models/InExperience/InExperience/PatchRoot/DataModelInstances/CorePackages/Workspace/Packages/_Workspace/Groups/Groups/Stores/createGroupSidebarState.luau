local HttpService = game:GetService("HttpService")
local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent
local Signals = require(parent.Signals)
local foldSearchText = require(Groups.Common.foldSearchText)

local function createGroupSidebarState(groupId: string?, p, p2: string?, enterFrom: string?)
	local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
	local function overview(groupId2: string?) -- 2 equivalent calls inferred from this helper
		if groupId2 then
			return { groupId = groupId2, section = "overview" }
		end

		return nil
	end

	local signal, v = Signals.createSignal(overview(groupId)) -- inferred equivalent call

	local signal2, v2 = Signals.createSignal("")
	local signal3, setSearchVisible = Signals.createSignal(false)
	local signal4, v3 = Signals.createSignal("")

	local signal5, v4 = Signals.createSignal(not p and {} or table.clone(p))
	local signal6, setScrollPosition = Signals.createSignal(Vector2.zero)
	local signal7, v5 = Signals.createSignal({})
	local signal8, v6 = Signals.createSignal(p2)
	local v7 = {}
	local thread = nil

	local sessionId = HttpService:GenerateGUID(false)

	local now = nil
	local flag = false

	local v8 = {}
	local v9 = false
	local signal9, setPageActive = Signals.createSignal(false)

	local function cancelSearch() -- 1 equivalent call inferred from this helper
		if thread then
			task.cancel(thread)
			thread = nil
		end
	end

	local function applyQuery(p3: string) -- 1 equivalent call inferred from this helper
		if p3 ~= signal4(false) then
			v3(p3)
		end
	end

	return {
		activeDestination = signal,
		selectedGroupId = function(p3)
			local v2 = signal(p3)
			return if v2 then v2.groupId else nil
		end,
		selectGroup = function(groupId2: string?)
			v(overview(groupId2)) -- inferred equivalent call
		end,
		searchText = signal2,
		searchVisible = signal3,
		setSearchVisible = setSearchVisible,
		query = signal4,
		expanded = signal5,
		hasEntryExpansion = p ~= nil,
		scrollPosition = signal6,
		setScrollPosition = setScrollPosition,
		revealTarget = signal8,
		clearReveal = function()
			v6(nil)
		end,
		setSectionFrame = function(p3: string, p4)
			v7[p3] = p4
		end,
		getSectionFrame = function(p3: string)
			return v7[p3]
		end,
		isVisiting = function(p3: string, p4): boolean
			return signal7(p4)[p3] == true
		end,
		setVisitingGroups = function(items)
			local set = {}

			for _, item in items do
				set[item] = true
			end

			v5(set)
		end,
		sectionRefreshCount = sidebarChangeCounts.getRefreshCount,
		refreshSections = sidebarChangeCounts.markRefreshed,
		missedRefresh = sidebarChangeCounts.missedRefresh,
		countForLoad = sidebarChangeCounts.countForLoad,
		markLoaded = sidebarChangeCounts.markLoaded,
		setExpanded = function(p3: string, flag2: boolean)
			local clone = table.clone(signal5(false))
			clone[p3] = flag2
			v4(clone)
		end,
		setSearchText = function(p3: string)
			cancelSearch() -- inferred equivalent call
			v6(nil)
			v2(p3)

			if p3 == "" then
				if signal4(false) ~= "" then
					v3("")
				end
			else
				thread = task.delay(0.4, function()
					thread = nil
					applyQuery(foldSearchText(p3)) -- inferred equivalent call
				end)
			end
		end,
		pageActive = signal9,
		setPageActive = setPageActive,
		sessionId = function()
			return sessionId
		end,
		startSession = function()
			if now ~= nil then
				return nil
			end

			if flag then
				sessionId = HttpService:GenerateGUID(false)
			end

			flag = true
			now = os.clock()
			v9 = false
			return { sessionId = sessionId, enterFrom = enterFrom }
		end,
		exposePage = function(): boolean
			if now == nil or v9 then
				return false
			end

			v9 = true
			return true
		end,
		endSession = function()
			local v10 = now

			if v10 == nil then
				return nil
			end

			now = nil
			return {
				sessionId = sessionId,
				sessionDuration = math.round((os.clock() - v10) * 1000)
			}
		end,
		registerRowImpression = function(p3: string, p4: string)
			v8[p3] = p4
			return function()
				if v8[p3] == p4 then
					v8[p3] = nil
				end
			end
		end,
		rowImpressionId = function(p3: string)
			return v8[p3]
		end,
		dispose = cancelSearch
	}
end

return createGroupSidebarState
