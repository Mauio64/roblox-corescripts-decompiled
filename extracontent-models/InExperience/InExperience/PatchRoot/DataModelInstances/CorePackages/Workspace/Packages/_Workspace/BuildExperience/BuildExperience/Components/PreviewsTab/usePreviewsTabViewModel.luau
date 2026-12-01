local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local GameDetail = require(parent.GameDetail)
local Localization = require(parent.Localization)
local Navigation = require(parent.Navigation)
local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useStore = RoactUtils.Hooks.RoactRodux.useStore

local descriptionWithGroupIcon = require(BuildExperience.utils.descriptionWithGroupIcon)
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

local function usePreviewsTabViewModel(p)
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

	local results = p.results
	local loadMore = results.loadMore

	local v5 = React.useCallback(function(universeId: number)
		sendBuildExperienceEvent("PREVIEW_CLICK", { universeId = universeId }, {
			context = "BuildPreviews"
		})

		OpenGameDetails(tostring(universeId), getGameDetailsNavigation(getRootNavigation(v)), {
			source = "BuildPreviews"
		})(v2)
	end, { v, v2 })

	local rows = React.useMemo(function()
		local result = table.create(#results.items)

		for _, item in results.items do
			local v6 = {
				universeId = item.universeId,
				title = item.experienceName,
				description = 0,
				gameIcon = 0,
				onActivated = 0
			}
			local description

			if item.isGroupGame then
				description = descriptionWithGroupIcon(nil, true, item.creatorName)
			else
				description = item.creatorName
			end

			v6.description = description

			v6.gameIcon = item.gameIcon
			function v6.onActivated()
				v5(item.universeId)
			end

			table.insert(result, v6)
		end

		return result
	end, { v5, results.items })

	local loadMoreIfNeeded = React.useCallback(function(data)
		local y = data.AbsoluteCanvasSize.Y

		if data.CanvasPosition.Y <= 0 or y <= 0 or data.AbsoluteWindowSize.Y <= 0 then
			return
		end

		if math.max(0, y - data.AbsoluteWindowSize.Y - 250) < data.CanvasPosition.Y then
			loadMore()
		end
	end, { loadMore })

	local v6 = {
		rows = rows,
		listStatus = results.status,
		loadError = v4.loadError,
		isLoadingMore = results.isLoadingMore,
		failedLoadMore = results.failedLoadMore,
		refresh = results.refresh,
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

	v6.emptyText = emptyText
	return v6
end

return usePreviewsTabViewModel
