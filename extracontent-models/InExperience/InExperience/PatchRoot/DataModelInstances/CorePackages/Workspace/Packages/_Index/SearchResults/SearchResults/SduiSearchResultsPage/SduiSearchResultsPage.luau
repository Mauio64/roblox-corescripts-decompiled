local parent = script:FindFirstAncestor("SearchResults").Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local UIBlox = require(parent.UIBlox)
local EmptyState = UIBlox.App.Indicator.EmptyState
local Images = UIBlox.App.ImageSet.Images
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local AppComposition = require(parent.AppComposition)
local CompositionTags = AppComposition.CompositionTags
require(parent.VideoUtils)
local SharedFlags = require(parent.SharedFlags)
local FFlagSduiPageEntryPointResolvedSlot = SharedFlags.FFlagSduiPageEntryPointResolvedSlot
local SharedFlags2 = require(parent.SharedFlags)
local FFlagSduiSearchGuidedPills = SharedFlags2.FFlagSduiSearchGuidedPills
local SharedFlags3 = require(parent.SharedFlags)
local FFlagSduiReleaseSearchResultsPageState = SharedFlags3.FFlagSduiReleaseSearchResultsPageState
local SharedFlags4 = require(parent.SharedFlags)
local FFlagLuaAppSduiSearchResultsVideoPreview = SharedFlags4.FFlagLuaAppSduiSearchResultsVideoPreview

local fetchSearchResultsPageIfNeeded = require(script.Parent.fetchSearchResultsPageIfNeeded)
local getSearchResultsPageConfigKey = require(script.Parent.getSearchResultsPageConfigKey)
local useIsSearchResultsPageEmpty = require(script.Parent.useIsSearchResultsPageEmpty)
local SduiSearchGuidedPillScope = require(script.Parent.GuidedPill.SduiSearchGuidedPillScope)
local searchGuidedPillRequest = require(script.Parent.GuidedPill.searchGuidedPillRequest)

local SearchPage = AppPage.SearchPage
local iconsstatusoof_xlarge = Images["icons/status/oof_xlarge"]

local function SduiSearchResultsPage(props)
	local searchKeyword = props.searchKeyword
	local searchUuid = props.searchUuid
	local globalSessionId = props.globalSessionId
	local pageTopPadding = props.pageTopPadding
	local searchResultsPageConfigKey = getSearchResultsPageConfigKey(searchUuid)

	local pageTimer = React.useMemo(function()
		return SduiLoadTimer.createLoadTimer(SearchPage)
	end, { searchResultsPageConfigKey })

	React.useEffect(function()
		if searchKeyword and searchKeyword ~= "" then
			fetchSearchResultsPageIfNeeded(searchKeyword, searchUuid, globalSessionId, pageTimer)
		end
	end, { searchKeyword, searchUuid, globalSessionId, pageTimer })

	if FFlagSduiSearchGuidedPills then
		React.useMemo(function()
			return getSduiClientPageScope(searchResultsPageConfigKey)
		end, { searchResultsPageConfigKey })
	end

	if FFlagSduiReleaseSearchResultsPageState then
		React.useEffect(function()
			return function()
				if FFlagSduiSearchGuidedPills then
					SduiSearchGuidedPillScope.clear(searchResultsPageConfigKey)
				end

				getSduiApiStore().releaseConfigKey(searchResultsPageConfigKey)
			end
		end, { searchResultsPageConfigKey })
	end

	local useCallback = React.useCallback
	local function fn()
		if searchKeyword and searchKeyword ~= "" then
			local loadTimer = SduiLoadTimer.createLoadTimer(SearchPage)
			loadTimer.start("refresh")

			if FFlagSduiSearchGuidedPills then
				searchGuidedPillRequest.refreshFeed({
					configKey = searchResultsPageConfigKey,
					loadTimer = loadTimer
				})
			else
				fetchSearchResultsPageIfNeeded(searchKeyword, searchUuid, globalSessionId, loadTimer, true)
			end
		end
	end

	local v

	if FFlagSduiSearchGuidedPills then
		v = searchResultsPageConfigKey
	end

	local refresh = useCallback(fn, { searchKeyword, searchUuid, globalSessionId, v })

	local v2 = useIsSearchResultsPageEmpty(searchResultsPageConfigKey)

	local v3 = useLocalization({ noResultsFound = "CommonUI.Controls.NoResultsFound" })

	if not searchKeyword or searchKeyword == "" then
		return nil
	end

	local createElement = React.createElement
	local v4 = {
		appPage = SearchPage,
		configKey = searchResultsPageConfigKey,
		pageTimer = pageTimer,
		includeNavigationHeaderBar = false,
		refresh = refresh,
		contentTag = CompositionTags.ContentRegion.Body,
		pageTopPadding = 0,
		resolvedSlot = 0,
		onScrollDirectionChanged = 0,
		videoPlaybackContext = 0
	}

	if v2 then
		pageTopPadding = nil
	end

	v4.pageTopPadding = pageTopPadding
	local resolvedSlot

	if FFlagSduiPageEntryPointResolvedSlot and v2 then
		resolvedSlot = React.createElement(EmptyState, {
			icon = iconsstatusoof_xlarge,
			text = v3.noResultsFound
		})
	end

	v4.resolvedSlot = resolvedSlot

	v4.onScrollDirectionChanged = props.onScrollDirectionChanged
	local videoPlaybackContext

	if FFlagLuaAppSduiSearchResultsVideoPreview then
		videoPlaybackContext = props.videoPlaybackContext
	end

	v4.videoPlaybackContext = videoPlaybackContext
	return createElement(SduiPageEntryPoint, v4)
end

return React.memo(SduiSearchResultsPage)
