local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local foldSearchText = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/foldSearchText")

local function createGroupSidebarState(p2, p3, p4)
	local sidebarChangeCounts = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/sidebarChangeCounts")
	local function overview(p5)
		if p5 then
			return { groupId = p5, section = "overview" }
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

	local function cancelSearch()
		if thread then
			task.cancel(thread)
			thread = nil
		end
	end

	local function applyQuery(p5)
		if p5 ~= signal4(false) then
			v10(Vector2.zero)
			v8(p5)
		end
	end

	return {
		activeDestination = signal,
		selectedGroupId = function(p5)
			local v6 = signal(p5)

			if v6 then
				return v6.groupId
			end

			return nil
		end,
		selectGroup = function(p5)
			v5(p5 and { groupId = p5, section = "overview" } or nil)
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
		setSectionFrame = function(p5, p6)
			v13[p5] = p6
		end,
		getSectionFrame = function(p5)
			return v13[p5]
		end,
		isVisiting = function(p5, p6): boolean
			return signal7(p6)[p5] == true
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
		setExpanded = function(p5, p6)
			local clone = table.clone(signal5(false))
			clone[p5] = p6
			v9(clone)
		end,
		setSearchText = function(p5)
			if thread then
				task.cancel(thread)
				thread = nil
			end

			v12(nil)
			v6(p5)

			if p5 == "" then
				if signal4(false) ~= "" then
					v10(Vector2.zero)
					v8("")
				end
			else
				thread = task.delay(0.4, function()
					thread = nil
					local v14 = foldSearchText(p5)

					if v14 ~= signal4(false) then
						v10(Vector2.zero)
						v8(v14)
					end
				end)
			end
		end,
		dispose = cancelSearch
	}
end

return createGroupSidebarState
