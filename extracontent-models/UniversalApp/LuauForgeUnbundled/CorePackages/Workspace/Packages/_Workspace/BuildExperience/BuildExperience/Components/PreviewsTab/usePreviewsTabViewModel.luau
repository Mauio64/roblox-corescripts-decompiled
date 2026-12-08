local GameDetail = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/GameDetail")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Navigation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/RoactUtils").Hooks.RoactRodux.useStore
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")

local descriptionWithGroupIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/descriptionWithGroupIcon")
local FFlagBuildExperienceUnreadService = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceUnreadService")
local FFlagBuildUpdatedSearchUXForGA = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildUpdatedSearchUXForGA")
local getGameDetailsNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/getGameDetailsNavigation")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/PreviewsTab/PreviewsTabView")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/PreviewsTab/usePreviewResults")

local openGameDetails = GameDetail.OpenGameDetails
local getRootNavigation = Navigation.getRootNavigation
local useLocalization = Localization.Hooks.useLocalization
local useNavigation = Navigation.useNavigation

local function usePreviewsTabViewModel(data)
	local v5 = useNavigation()
	local v6 = useStore()
	local v8 = {
		loadError = LocalizationStrings.MY_CREATIONS_LOAD_ERROR,
		noGames = LocalizationStrings.MY_CREATIONS_NO_GAMES,
		noSearchResults = 0
	}
	local v9 = if FFlagBuildUpdatedSearchUXForGA then LocalizationStrings.LIBRARY_SEARCH_EMPTY else nil
	v8.noSearchResults = v9
	local v10 = useLocalization(v8)

	local results = data.results
	local loadMore = results.loadMore

	local v11 = React.useCallback(function(p2)
		sendBuildExperienceEvent("PREVIEW_CLICK", { universeId = p2 }, { context = "BuildPreviews" })

		openGameDetails(tostring(p2), getGameDetailsNavigation(getRootNavigation(v5)), {
			source = "BuildPreviews"
		})(v6)
	end, { v5, v6 })

	local items = results.items
	local v13 = if FFlagBuildExperienceUnreadService then data.unreadEntries or false else nil
	local v14 = React.useMemo(function()
		local universeIdSet

		if FFlagBuildExperienceUnreadService and data.unreadEntries ~= nil then
			universeIdSet = {}

			for k, unreadEntry in data.unreadEntries do
				universeIdSet[unreadEntry.universeId] = true
			end
		end

		local result = table.create(#results.items)

		for k, item in results.items do
			local v15 = {
				universeId = item.universeId,
				title = item.experienceName,
				description = 0,
				gameIcon = 0,
				hasUnseenAttention = 0,
				onActivated = 0
			}
			local v16 = if item.isGroupGame then descriptionWithGroupIcon(nil, true, item.creatorName) else item.creatorName
			v15.description = v16

			v15.gameIcon = item.gameIcon
			local v17 = if universeIdSet ~= nil then universeIdSet[tostring(item.universeId)] == true else nil
			v15.hasUnseenAttention = v17
			function v15.onActivated()
				v11(item.universeId)
			end

			table.insert(result, v15)
		end

		return result
	end, { v11, items, v13 })

	local v15 = React.useCallback(function(data2)
		local y = data2.AbsoluteCanvasSize.Y

		if data2.CanvasPosition.Y <= 0 or y <= 0 or data2.AbsoluteWindowSize.Y <= 0 then
			return
		end

		if math.max(0, y - data2.AbsoluteWindowSize.Y - 250) < data2.CanvasPosition.Y then
			loadMore()
		end
	end, { loadMore })

	local v16 = results.refresh

	if FFlagBuildExperienceUnreadService then
		local refreshUnread = data.refreshUnread
		v16 = React.useCallback(function()
			if refreshUnread ~= nil then
				refreshUnread()
			end

			return results.refresh()
		end, { results.refresh, refreshUnread or false })
	end

	local v17 = {
		rows = v14,
		listStatus = results.status,
		loadError = v10.loadError,
		isLoadingMore = results.isLoadingMore,
		failedLoadMore = results.failedLoadMore,
		refresh = v16,
		loadMoreIfNeeded = v15,
		retryLoadMore = loadMore,
		emptyText = 0
	}

	local v18 = if FFlagBuildUpdatedSearchUXForGA and results.query ~= "" then v10.noSearchResults else v10.noGames
	v17.emptyText = v18
	return v17
end

return usePreviewsTabViewModel
