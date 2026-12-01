local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/Localization").Hooks.useLocalization
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/UIBlox")
local emptyState = UIBlox.App.Indicator.EmptyState
local images = UIBlox.App.ImageSet.Images
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiSharedUtilities")
local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local sduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/RobloxAppEnums").AppPage
local compositionTags = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/AppComposition").CompositionTags
require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/VideoUtils")
local fFlagSduiPageEntryPointResolvedSlot = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SharedFlags").FFlagSduiPageEntryPointResolvedSlot
local fFlagSduiSearchGuidedPills = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SharedFlags").FFlagSduiSearchGuidedPills
local fFlagSduiReleaseSearchResultsPageState = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SharedFlags").FFlagSduiReleaseSearchResultsPageState
local fFlagLuaAppSduiSearchResultsVideoPreview = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SharedFlags").FFlagLuaAppSduiSearchResultsVideoPreview

local fetchSearchResultsPageIfNeeded = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/fetchSearchResultsPageIfNeeded")
local getSearchResultsPageConfigKey = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/getSearchResultsPageConfigKey")
local useIsSearchResultsPageEmpty = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/useIsSearchResultsPageEmpty")
local SduiSearchGuidedPillScope = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/GuidedPill/SduiSearchGuidedPillScope")
local searchGuidedPillRequest = require("@game/CorePackages/Workspace/Packages/_Index/SearchResults/SearchResults/SduiSearchResultsPage/GuidedPill/searchGuidedPillRequest")

local searchPage = appPage.SearchPage
local iconsstatusoof_xlarge = images["icons/status/oof_xlarge"]

local function SduiSearchResultsPage(props)
	local searchKeyword = props.searchKeyword
	local searchUuid = props.searchUuid
	local globalSessionId = props.globalSessionId
	local pageTopPadding = props.pageTopPadding
	local v5 = getSearchResultsPageConfigKey(searchUuid)

	local v6 = React.useMemo(function()
		return sduiLoadTimer.createLoadTimer(searchPage)
	end, { v5 })

	React.useEffect(function()
		if searchKeyword and searchKeyword ~= "" then
			fetchSearchResultsPageIfNeeded(searchKeyword, searchUuid, globalSessionId, v6)
		end
	end, { searchKeyword, searchUuid, globalSessionId, v6 })

	if fFlagSduiSearchGuidedPills then
		React.useMemo(function()
			return getSduiClientPageScope(v5)
		end, { v5 })
	end

	if fFlagSduiReleaseSearchResultsPageState then
		React.useEffect(function()
			return function()
				if fFlagSduiSearchGuidedPills then
					SduiSearchGuidedPillScope.clear(v5)
				end

				getSduiApiStore().releaseConfigKey(v5)
			end
		end, { v5 })
	end

	local function fn()
		if searchKeyword and searchKeyword ~= "" then
			local loadTimer = sduiLoadTimer.createLoadTimer(searchPage)
			loadTimer.start("refresh")

			if fFlagSduiSearchGuidedPills then
				searchGuidedPillRequest.refreshFeed({ configKey = v5, loadTimer = loadTimer })
			else
				fetchSearchResultsPageIfNeeded(searchKeyword, searchUuid, globalSessionId, loadTimer, true)
			end
		end
	end

	local v9 = React.useCallback(fn, {
		searchKeyword,
		searchUuid,
		globalSessionId,
		if fFlagSduiSearchGuidedPills then v5 else nil
	})

	local v10 = useIsSearchResultsPageEmpty(v5)

	local v11 = useLocalization({ noResultsFound = "CommonUI.Controls.NoResultsFound" })

	if not searchKeyword or searchKeyword == "" then
		return nil
	end

	local createElement = React.createElement
	local v13 = {
		appPage = searchPage,
		configKey = v5,
		pageTimer = v6,
		includeNavigationHeaderBar = false,
		refresh = v9,
		contentTag = compositionTags.ContentRegion.Body,
		pageTopPadding = 0,
		resolvedSlot = 0,
		onScrollDirectionChanged = 0,
		videoPlaybackContext = 0
	}

	if v10 then
		pageTopPadding = nil
	end

	v13.pageTopPadding = pageTopPadding

	local v14 = if fFlagSduiPageEntryPointResolvedSlot and v10 then React.createElement(emptyState, {
		icon = iconsstatusoof_xlarge,
		text = v11.noResultsFound
	}) else nil
	v13.resolvedSlot = v14

	v13.onScrollDirectionChanged = props.onScrollDirectionChanged
	local v15 = if fFlagLuaAppSduiSearchResultsVideoPreview then props.videoPlaybackContext else nil
	v13.videoPlaybackContext = v15
	return createElement(sduiPageEntryPoint, v13)
end

return React.memo(SduiSearchResultsPage)
