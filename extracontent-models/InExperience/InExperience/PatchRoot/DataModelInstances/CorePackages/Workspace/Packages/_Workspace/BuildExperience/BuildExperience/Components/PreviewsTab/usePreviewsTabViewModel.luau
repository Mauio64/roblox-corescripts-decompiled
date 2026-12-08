local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local GameDetail = require(parent.GameDetail)
local Localization = require(parent.Localization)
local Navigation = require(parent.Navigation)
local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useStore = RoactUtils.Hooks.RoactRodux.useStore
require(parent.DataHydration.CreatorAgentChat)

local descriptionWithGroupIcon = require(BuildExperience.utils.descriptionWithGroupIcon)
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local getGameDetailsNavigation = require(BuildExperience.utils.getGameDetailsNavigation)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
require(script.Parent.PreviewsTabView)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
require(script.Parent.usePreviewResults)

local OpenGameDetails = GameDetail.OpenGameDetails
local getRootNavigation = Navigation.getRootNavigation
local useLocalization = Localization.Hooks.useLocalization
local useNavigation = Navigation.useNavigation

local function usePreviewsTabViewModel(data)
	local v = useNavigation()
	local v2 = useStore()
	local v3 = {
		loadError = LocalizationStrings.MY_CREATIONS_LOAD_ERROR,
		noGames = LocalizationStrings.MY_CREATIONS_NO_GAMES,
		noSearchResults = 0
	}
	local noSearchResults

	if FFlagBuildUpdatedSearchUXForGA then
		noSearchResults = LocalizationStrings.LIBRARY_SEARCH_EMPTY
	end

	v3.noSearchResults = noSearchResults
	local v4 = useLocalization(v3)

	local results = data.results
	local loadMore = results.loadMore

	local v5 = React.useCallback(function(universeId: number)
		sendBuildExperienceEvent("PREVIEW_CLICK", { universeId = universeId }, {
			context = "BuildPreviews"
		})

		OpenGameDetails(tostring(universeId), getGameDetailsNavigation(getRootNavigation(v)), {
			source = "BuildPreviews"
		})(v2)
	end, { v, v2 })

	local items = results.items
	local v6

	if FFlagBuildExperienceUnreadService then
		v6 = data.unreadEntries or false
	end

	local rows = React.useMemo(function()
		local universeIdSet

		if FFlagBuildExperienceUnreadService and data.unreadEntries ~= nil then
			universeIdSet = {}

			for _, unreadEntry in data.unreadEntries do
				universeIdSet[unreadEntry.universeId] = true
			end
		end

		local result = table.create(#results.items)

		for _, item in results.items do
			local v7 = {
				universeId = item.universeId,
				title = item.experienceName,
				description = 0,
				gameIcon = 0,
				hasUnseenAttention = 0,
				onActivated = 0
			}
			local description

			if item.isGroupGame then
				description = descriptionWithGroupIcon(nil, true, item.creatorName)
			else
				description = item.creatorName
			end

			v7.description = description

			v7.gameIcon = item.gameIcon
			local hasUnseenAttention

			if universeIdSet ~= nil then
				hasUnseenAttention = universeIdSet[tostring(item.universeId)] == true
			end

			v7.hasUnseenAttention = hasUnseenAttention
			function v7.onActivated()
				v5(item.universeId)
			end

			table.insert(result, v7)
		end

		return result
	end, { v5, items, v6 })

	local loadMoreIfNeeded = React.useCallback(function(data2)
		local y = data2.AbsoluteCanvasSize.Y

		if data2.CanvasPosition.Y <= 0 or y <= 0 or data2.AbsoluteWindowSize.Y <= 0 then
			return
		end

		if math.max(0, y - data2.AbsoluteWindowSize.Y - 250) < data2.CanvasPosition.Y then
			loadMore()
		end
	end, { loadMore })

	local refresh = results.refresh

	if FFlagBuildExperienceUnreadService then
		local refreshUnread = data.refreshUnread
		refresh = React.useCallback(function()
			if refreshUnread ~= nil then
				refreshUnread()
			end

			return results.refresh()
		end, { results.refresh, refreshUnread or false })
	end

	local v7 = {
		rows = rows,
		listStatus = results.status,
		loadError = v4.loadError,
		isLoadingMore = results.isLoadingMore,
		failedLoadMore = results.failedLoadMore,
		refresh = refresh,
		loadMoreIfNeeded = loadMoreIfNeeded,
		retryLoadMore = loadMore,
		emptyText = 0
	}
	local emptyText

	if FFlagBuildUpdatedSearchUXForGA and results.query ~= "" then
		emptyText = v4.noSearchResults
	else
		emptyText = v4.noGames
	end

	v7.emptyText = emptyText
	return v7
end

return usePreviewsTabViewModel
