local HttpService = game:GetService("HttpService")

local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local foldSearchText = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/foldSearchText")

local function createGroupSidebarState(p2, p3, p4, p5)
	local sidebarChangeCounts = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/sidebarChangeCounts")
	local function overview(p6)
		if p6 then
			return { groupId = p6, section = "overview" }
		end

		return nil
	end
	local signal, v5 = Signals.createSignal(p2 and { groupId = p2, section = "overview" } or nil)

	local signal2, v6 = Signals.createSignal("")
	local signal3, v7 = Signals.createSignal(false)
	local signal4, v8 = Signals.createSignal("")

	local signal5, v9 = Signals.createSignal(not p3 and {} or table.clone(p3))
	local signal6, v10 = Signals.createSignal(Vector2.zero)
	local signal7, v11 = Signals.createSignal({})
	local signal8, v12 = Signals.createSignal(p4)
	local v13 = {}
	local thread = nil

	local v14 = HttpService:GenerateGUID(false)

	local now = nil
	local flag = false

	local v15 = {}
	local v16 = false
	local signal9, v17 = Signals.createSignal(false)

	local function cancelSearch()
		if thread then
			task.cancel(thread)
			thread = nil
		end
	end

	local function applyQuery(p6)
		if p6 ~= signal4(false) then
			v8(p6)
		end
	end

	return {
		activeDestination = signal,
		selectedGroupId = function(p6)
			local v6 = signal(p6)

			if v6 then
				return v6.groupId
			end

			return nil
		end,
		selectGroup = function(p6)
			v5(p6 and { groupId = p6, section = "overview" } or nil)
		end,
		searchText = signal2,
		searchVisible = signal3,
		setSearchVisible = v7,
		query = signal4,
		expanded = signal5,
		hasEntryExpansion = p3 ~= nil,
		scrollPosition = signal6,
		setScrollPosition = v10,
		revealTarget = signal8,
		clearReveal = function()
			v12(nil)
		end,
		setSectionFrame = function(p6, p7)
			v13[p6] = p7
		end,
		getSectionFrame = function(p6)
			return v13[p6]
		end,
		isVisiting = function(p6, p7): boolean
			return signal7(p7)[p6] == true
		end,
		setVisitingGroups = function(items)
			local set = {}

			for k, item in items do
				set[item] = true
			end

			v11(set)
		end,
		sectionRefreshCount = sidebarChangeCounts.getRefreshCount,
		refreshSections = sidebarChangeCounts.markRefreshed,
		missedRefresh = sidebarChangeCounts.missedRefresh,
		countForLoad = sidebarChangeCounts.countForLoad,
		markLoaded = sidebarChangeCounts.markLoaded,
		setExpanded = function(p6, p7)
			local clone = table.clone(signal5(false))
			clone[p6] = p7
			v9(clone)
		end,
		setSearchText = function(p6)
			if thread then
				task.cancel(thread)
				thread = nil
			end

			v12(nil)
			v6(p6)

			if p6 == "" then
				if signal4(false) ~= "" then
					v8("")
				end
			else
				thread = task.delay(0.4, function()
					thread = nil
					local v18 = foldSearchText(p6)

					if v18 ~= signal4(false) then
						v8(v18)
					end
				end)
			end
		end,
		pageActive = signal9,
		setPageActive = v17,
		sessionId = function()
			return v14
		end,
		startSession = function()
			if now ~= nil then
				return nil
			end

			if flag then
				v14 = HttpService:GenerateGUID(false)
			end

			flag = true
			now = os.clock()
			v16 = false
			return { sessionId = v14, enterFrom = p5 }
		end,
		exposePage = function(): boolean
			if now == nil or v16 then
				return false
			end

			v16 = true
			return true
		end,
		endSession = function()
			local v18 = now

			if v18 == nil then
				return nil
			end

			now = nil
			return {
				sessionId = v14,
				sessionDuration = math.round((os.clock() - v18) * 1000)
			}
		end,
		registerRowImpression = function(p6, p7)
			v15[p6] = p7
			return function()
				if v15[p6] == p7 then
					v15[p6] = nil
				end
			end
		end,
		rowImpressionId = function(p6)
			return v15[p6]
		end,
		dispose = cancelSearch
	}
end

return createGroupSidebarState
