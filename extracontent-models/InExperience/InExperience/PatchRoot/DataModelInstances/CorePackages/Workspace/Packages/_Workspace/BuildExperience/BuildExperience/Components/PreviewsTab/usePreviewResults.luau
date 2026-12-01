local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Players = game:GetService("Players")

local DataHydration = require(parent.DataHydration)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

local CreatorGroups = require(parent.DataHydration.CreatorGroups)
local UniverseSearch = require(parent.DataHydration.UniverseSearch)

local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local GamesFilter = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)
require(BuildExperience.Stores.GetMyCreationsFilterStore)
local GetSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore)
require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local thumbForUniverseId = require(BuildExperience.utils.thumbForUniverseId)
local useActiveTabQuery = require(BuildExperience.utils.useActiveTabQuery)
local useCursorSearchPages = require(BuildExperience.utils.useCursorSearchPages)

local DataStatus = DataHydration.DataStatus
local useSignalState = SignalsReact.useSignalState

local v = { games = GamesFilter.All }
local previewGroups = {}
local v2 = {}

local function toPreviewItem(item)
	local previewItem = {
		universeId = item.id,
		experienceName = item.name or "",
		creatorName = 0,
		gameIcon = 0,
		isGroupGame = 0
	}
	local creatorName

	if typeof(item.creatorName) == "string" and item.creatorName ~= "" then
		creatorName = item.creatorName
	end

	previewItem.creatorName = creatorName
	previewItem.gameIcon = thumbForUniverseId(item.id)
	previewItem.isGroupGame = item.creatorType == "Group"
	return previewItem
end

local function createSource(creators, search: string)
	local v3 = table.create(#creators)

	for k, item in creators do
		v3[k] = `{item.creatorType}:{item.creatorTargetId}`
	end

	local joined = table.concat(v3, ",")

	if FFlagBuildUpdatedSearchUXForGA then
		joined = ("%*\0%*"):format(search, joined)
	end

	if not FFlagBuildUpdatedSearchUXForGA or search == "" then
		search = nil
	end

	return {
		key = joined,
		params = {
			creators = creators,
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

local function usePreviewSources(creatorGroupsStore, userId: number, filter, p: string)
	local v3 = React.useMemo(function()
		return (creatorGroupsStore.getAndFetchGroups("BuildPreview"))
	end, { creatorGroupsStore })

	local v4 = useSignalState(v3.data)
	local v5 = useSignalState(v3.status)

	local games = filter.games
	local groupId = filter.groupId

	local useMemo = React.useMemo
	local function fn()
		if v4 == nil and games ~= GamesFilter.SharedGames then
			local v6 = { sources = nil, previewGroups = previewGroups, status = 0 }
			local status

			if v5 == DataStatus.Failed then
				status = DataStatus.Failed
			else
				status = DataStatus.NotReady
			end

			v6.status = status
			return v6
		else
			local previewGroups2

			if v4 == nil then
				previewGroups2 = previewGroups
			else
				previewGroups2 = v4.groups
			end

			local v6 = false

			for _, v7 in previewGroups2 do
				v6 = v6 or v7.id == groupId
			end

			local sources = {}

			if games ~= GamesFilter.SharedGames then
				local creators = {}

				for _, v7 in previewGroups2 do
					if not v6 or games ~= GamesFilter.GroupGames or v7.id == groupId then
						table.insert(creators, { creatorType = "Group", creatorTargetId = v7.id })
					end
				end

				if #creators > 0 then
					local v7

					if FFlagBuildUpdatedSearchUXForGA then
						v7 = p
					end

					table.insert(sources, createSource(creators, v7))
				end
			end

			if games ~= GamesFilter.GroupGames then
				local v7

				if FFlagBuildUpdatedSearchUXForGA then
					v7 = p
				end

				table.insert(sources, createSource({
					{ creatorType = "Team", creatorTargetId = userId }
				}, v7))
			end

			return { sources = sources, previewGroups = previewGroups2, status = DataStatus.Ready }
		end
	end

	local v6

	if FFlagBuildUpdatedSearchUXForGA then
		v6 = p
	end

	return (useMemo(fn, { games, groupId, v4, v5, userId, v6 }))
end

local function usePreviewResults(data)
	local searchStore = data.searchStore or UniverseSearch.getUniverseSearchStore()
	local creatorGroupsStore = data.creatorGroupsStore or CreatorGroups.getCreatorGroupsStore()
	local userId = data.userId or not Players.LocalPlayer and 0 or Players.LocalPlayer.UserId
	local isFocused = data.isFocused ~= false
	local query

	if FFlagBuildUpdatedSearchUXForGA then
		query = useActiveTabQuery(
			data.searchQueryStore or GetSearchQueryStore(),
			isFocused and data.isActiveTab ~= false
		)
	end

	local filter = data.filter or v
	local v3

	if FFlagBuildUpdatedSearchUXForGA then
		v3 = query
	end

	local v4 = usePreviewSources(creatorGroupsStore, userId, filter, v3)

	local v5 = useCursorSearchPages({ searchStore = searchStore, sources = v4.sources })

	local refresh = v5.refresh
	local games = filter.games
	local refresh2 = React.useCallback(function()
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
			refresh2():catch(ignorePromiseRejection)
		end
	end, { isFocused, refresh2 })

	local items = React.useMemo(function()
		if #v5.items == 0 then
			return v2
		end

		local result = table.create(#v5.items)

		for _, item in v5.items do
			table.insert(result, toPreviewItem(item))
		end

		return result
	end, { v5.items })

	local status = if v4.sources == nil then v4.status else v5.status

	if not FFlagBuildUpdatedSearchUXForGA then
		query = nil
	end

	return {
		items = items,
		status = status,
		query = query,
		hasPreviews = #items > 0,
		previewGroups = v4.previewGroups,
		isLoadingMore = v5.isLoadingMore,
		failedLoadMore = v5.failedLoadMore,
		refresh = refresh2,
		loadMore = v5.loadMore
	}
end

return usePreviewResults
