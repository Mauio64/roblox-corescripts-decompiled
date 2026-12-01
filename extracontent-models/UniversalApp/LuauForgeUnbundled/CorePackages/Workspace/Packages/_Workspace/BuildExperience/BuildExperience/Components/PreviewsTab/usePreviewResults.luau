local Players = game:GetService("Players")

local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsReact")

local CreatorGroups = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorGroups")
local UniverseSearch = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/UniverseSearch")

local FFlagBuildUpdatedSearchUXForGA = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildUpdatedSearchUXForGA")
local GamesFilter = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetMyCreationsFilterStore/GamesFilter")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetMyCreationsFilterStore")
local GetSearchQueryStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore/createSearchQueryStore")
local thumbForUniverseId = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/thumbForUniverseId")
local useActiveTabQuery = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/useActiveTabQuery")
local useCursorSearchPages = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/useCursorSearchPages")

local dataStatus = DataHydration.DataStatus
local useSignalState = SignalsReact.useSignalState

local v5 = { games = GamesFilter.All }
local v6 = {}
local v7 = {}

local function toPreviewItem(item)
	local previewItem = {
		universeId = item.id,
		experienceName = item.name or "",
		creatorName = 0,
		gameIcon = 0,
		isGroupGame = 0
	}
	local v8 = if typeof(item.creatorName) == "string" and item.creatorName ~= "" then item.creatorName else nil
	previewItem.creatorName = v8
	previewItem.gameIcon = thumbForUniverseId(item.id)
	previewItem.isGroupGame = item.creatorType == "Group"
	return previewItem
end

local function createSource(list, search)
	local v8 = table.create(#list)

	for k, item in list do
		v8[k] = `{item.creatorType}:{item.creatorTargetId}`
	end

	local joined = table.concat(v8, ",")

	if FFlagBuildUpdatedSearchUXForGA then
		joined = ("%*\0%*"):format(search, joined)
	end

	if not FFlagBuildUpdatedSearchUXForGA or search == "" then
		search = nil
	end

	return {
		key = joined,
		params = {
			creators = list,
			surface = "BuildPreview",
			isArchived = false,
			sortParam = "LastUpdated",
			sortOrder = "Desc",
			pageSize = 15,
			search = search
		}
	}
end

local function ignorePromiseRejection() end

local function usePreviewSources(p2, p3, p4, p5)
	local v8 = React.useMemo(function()
		return (p2.getAndFetchGroups("BuildPreview"))
	end, { p2 })

	local v9 = useSignalState(v8.data)
	local v10 = useSignalState(v8.status)

	local games = p4.games
	local groupId = p4.groupId

	local function fn()
		if v9 == nil and games ~= GamesFilter.SharedGames then
			local v11 = { sources = nil, previewGroups = v6, status = 0 }

			local v12 = if v10 == dataStatus.Failed then dataStatus.Failed else dataStatus.NotReady
			v11.status = v12
			return v11
		else
			local v11 = if v9 == nil then v6 else v9.groups
			local v12 = false

			for k, v13 in v11 do
				v12 = v12 or v13.id == groupId
			end

			local v13 = {}

			if games ~= GamesFilter.SharedGames then
				local v14 = {}

				for k, v15 in v11 do
					if not v12 or games ~= GamesFilter.GroupGames or v15.id == groupId then
						table.insert(v14, {
							creatorType = "Group",
							creatorTargetId = v15.id
						})
					end
				end

				if #v14 > 0 then
					local v16 = if FFlagBuildUpdatedSearchUXForGA then p5 else nil
					table.insert(v13, createSource(v14, v16))
				end
			end

			if games ~= GamesFilter.GroupGames then
				local v16 = if FFlagBuildUpdatedSearchUXForGA then p5 else nil
				table.insert(v13, createSource({
					{ creatorType = "Team", creatorTargetId = p3 }
				}, v16))
			end

			return { sources = v13, previewGroups = v11, status = dataStatus.Ready }
		end
	end

	return (React.useMemo(fn, {
		games,
		groupId,
		v9,
		v10,
		p3,
		if FFlagBuildUpdatedSearchUXForGA then p5 else nil
	}))
end

local function usePreviewResults(data)
	local searchStore = data.searchStore or UniverseSearch.getUniverseSearchStore()
	local creatorGroupsStore = data.creatorGroupsStore or CreatorGroups.getCreatorGroupsStore()
	local userId = data.userId or not Players.LocalPlayer and 0 or Players.LocalPlayer.UserId
	local isFocused = data.isFocused ~= false
	local v8

	if FFlagBuildUpdatedSearchUXForGA then
		v8 = useActiveTabQuery(data.searchQueryStore or GetSearchQueryStore(), isFocused and data.isActiveTab ~= false)
	end

	local filter = data.filter or v5
	local v10 = if FFlagBuildUpdatedSearchUXForGA then v8 else nil
	local v11 = usePreviewSources(creatorGroupsStore, userId, filter, v10)

	local v12 = useCursorSearchPages({ searchStore = searchStore, sources = v11.sources })

	local refresh = v12.refresh
	local games = filter.games
	local v13 = React.useCallback(function()
		if games ~= GamesFilter.SharedGames then
			creatorGroupsStore.fetchGroups("BuildPreview")
		end

		return refresh()
	end, { creatorGroupsStore, games, refresh })

	local ref = React.useRef(false)
	React.useEffect(function()
		local current = ref.current
		ref.current = isFocused

		if isFocused and not current then
			v13():catch(ignorePromiseRejection)
		end
	end, { isFocused, v13 })

	local v14 = React.useMemo(function()
		if #v12.items == 0 then
			return v7
		end

		local result = table.create(#v12.items)

		for k, item in v12.items do
			table.insert(result, toPreviewItem(item))
		end

		return result
	end, { v12.items })

	local v16 = if v11.sources == nil then v11.status else v12.status

	if not FFlagBuildUpdatedSearchUXForGA then
		v8 = nil
	end

	return {
		items = v14,
		status = v16,
		query = v8,
		hasPreviews = #v14 > 0,
		previewGroups = v11.previewGroups,
		isLoadingMore = v12.isLoadingMore,
		failedLoadMore = v12.failedLoadMore,
		refresh = v13,
		loadMore = v12.loadMore
	}
end

return usePreviewResults
