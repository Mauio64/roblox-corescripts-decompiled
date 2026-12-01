local CorePackages = game:GetService("CorePackages")
local IXPService = game:GetService("IXPService")

local roactNetworking = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").RoactNetworking
local useRoactService = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useRoactService

local React = require(CorePackages.Packages.React)
local Promise = require(CorePackages.Packages.Promise)

local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local UIBlox = require(CorePackages.Packages.UIBlox)
local retrievalStatus = UIBlox.App.Loading.Enum.RetrievalStatus
local loadingStateContainer = UIBlox.App.Container.LoadingStateContainer
local emptyState = UIBlox.App.Indicator.EmptyState
local images = UIBlox.App.ImageSet.Images
local module2 = require("@luauforge/bundled/dKY")
local useCollectionLayoutConfig = require("@luauforge/bundled/epy").useCollectionLayoutConfig
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
local usePreferredInput = Responsive.usePreferredInput
local module4 = require("@luauforge/bundled/gMx")
local useFeedVideoPlaybackContext = module4.useFeedVideoPlaybackContext
local getPlaybackDetectionMethod = module4.getPlaybackDetectionMethod

local createSearchResultsVideoAutoplayWinnerLine = require("@luauforge/bundled/fFT").createSearchResultsVideoAutoplayWinnerLine

local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/Style").useDesignTokens

local performFetch = require("@game/CorePackages/Workspace/Packages/Http").PerformFetch
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local searchTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").SearchTypes
local removeSduiRootConfig = require("@luauforge/bundled/dKY").RemoveSduiRootConfig
local modules = require("@luauforge/bundled/dAa").Modules
local removeTextSearchResults = modules.LuaApp.Actions.RemoveTextSearchResults
local context = modules.LuaApp.Components.Search.SearchTypeSelection.Context

local getTopSearchResultsFetchName = require("@luauforge/bundled/eoR").getTopSearchResultsFetchName

local module5 = require("@luauforge/bundled/iay")
local module6 = require("@luauforge/deferred/iaH")
local module7 = require("@luauforge/bundled/iaF")

local visibilityControl = require("@luauforge/bundled/dRO").VisibilityControl

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")

local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagLuaAppLayoutParamsInContext = SharedFlags.FFlagLuaAppLayoutParamsInContext
local fFlagSduiSearchResultsPageEnabled = SharedFlags.FFlagSduiSearchResultsPageEnabled
local fFlagSduiSrpShowNavOnNewSearch = SharedFlags.FFlagSduiSrpShowNavOnNewSearch
local fFlagLuaAppCompositionSearch = SharedFlags.FFlagLuaAppCompositionSearch
local fFlagLuaAppLogSearchTopPageExposure = SharedFlags.FFlagLuaAppLogSearchTopPageExposure
local fFlagLuaAppSduiSearchResultsVideoPreview = SharedFlags.FFlagLuaAppSduiSearchResultsVideoPreview
local fFlagLuaAppOneByTwoHoverIdleAutoplay = SharedFlags.FFlagLuaAppOneByTwoHoverIdleAutoplay
local fStringLuaAppSearchTopPageIxpLayer = SharedFlags.FStringLuaAppSearchTopPageIxpLayer

local searchPage = appPage.SearchPage

local iconsstatusoof_xlarge = images["icons/status/oof_xlarge"]

local function TopResultsSearchPage(props)
	if fFlagLuaAppLogSearchTopPageExposure then
		React.useEffect(function()
			IXPService:LogFlagLinkedUserLayerExposure(fStringLuaAppSearchTopPageIxpLayer)
		end, {})
	end

	if fFlagSduiSearchResultsPageEnabled then
		local sduiSearchResultsPage = require("@luauforge/bundled/fFT").SduiSearchResultsPage
		local size_600 = useDesignTokens().Size.Size_600

		local canvasTopPadding = if fFlagAppIaScrollAway then props.canvasTopPadding else nil
		local searchKeyword = props.searchParameters.searchKeyword

		if fFlagSduiSrpShowNavOnNewSearch then
			React.useEffect(function()
				if searchKeyword and searchKeyword ~= "" then
					visibilityControl.show()
				end
			end, { searchKeyword })
		end

		local v5

		if fFlagLuaAppSduiSearchResultsVideoPreview then
			local v6 = usePreferredInput()
			local v7 = React.useContext(context)
			local v9 = (if v7 then v7.activeSearchType else nil) == searchTypes.TopResults
			local selectorFrameRef = if v7 then v7.selectorFrameRef else nil

			local v10 = React.useMemo(function()
				return {
					getWinnerLineOffsetPx = createSearchResultsVideoAutoplayWinnerLine(),
					getVisibleTopY = function()
						local current = if selectorFrameRef then selectorFrameRef.current else nil

						if current then
							return current.AbsolutePosition.Y + current.AbsoluteSize.Y
						end

						return nil
					end,
					scoreWideTilesByTopRow = true
				}
			end, { selectorFrameRef })

			local v12 = if not fFlagLuaAppOneByTwoHoverIdleAutoplay then v6 == Responsive.Input.Touch else nil
			local v14

			if fFlagLuaAppOneByTwoHoverIdleAutoplay then
				v14 = getPlaybackDetectionMethod(v6, false)
			end

			v5 = useFeedVideoPlaybackContext(v12, true, v14, v10, true, not v9)
		end

		local createElement = React.createElement
		local v6 = {
			searchKeyword = searchKeyword,
			searchUuid = props.searchUuid,
			globalSessionId = props.omniSearchUuid,
			pageTopPadding = (canvasTopPadding or 0) + size_600,
			onScrollDirectionChanged = props.onScrollDirectionChanged,
			videoPlaybackContext = 0
		}

		if not fFlagLuaAppSduiSearchResultsVideoPreview then
			v5 = nil
		end

		v6.videoPlaybackContext = v5
		return createElement(sduiSearchResultsPage, v6)
	else
		local v5 = useLocalization({
			requestFailed = "Feature.Toast.NetworkingError.SomethingIsWrong",
			noResultsFound = "CommonUI.Controls.NoResultsFound"
		})

		local v6 = useRoactService(roactNetworking)
		local v7 = useDispatch()

		local v8 = React.useCallback(function()
			return v7(module6(v6, {
				keyword = props.searchParameters.searchKeyword,
				searchUuid = props.searchUuid,
				omniSearchUuid = props.omniSearchUuid,
				searchVertical = "blended"
			})):catch(function()
				return Promise.resolve()
			end)
		end, { props.searchParameters.searchKeyword, props.searchUuid, props.omniSearchUuid })

		React.useEffect(function()
			v8()
		end, { v8 })

		React.useEffect(function()
			return function()
				v7(removeSduiRootConfig(`{searchPage}_{props.searchUuid}`))
				v7(module7(props.searchUuid))
				v7(removeTextSearchResults(props.searchUuid))
			end
		end, { props.searchUuid, v7 })

		local v9 = useSelector(function(p2)
			local status = performFetch.GetStatus(
				p2,
				getTopSearchResultsFetchName("blended", props.searchUuid)
			)
			return retrievalStatus.fromRawValue(status)
		end)

		local v10 = v9 == retrievalStatus.Done
		local state, setState = React.useState(v10)

		React.useEffect(function()
			if not state and v10 then
				setState(true)
			end
		end, { state, v10 })

		local v11 = useSelector(function(p2)
			local v12 = p2.Personalization.OrderedOmniItems[searchPage]
				and p2.Personalization.OrderedOmniItems[searchPage][props.searchUuid]
				or nil

			return v12 and v12.allItems or {}
		end)

		local size_600 = useDesignTokens().Size.Size_600

		local state2 = nil
		local setState2 = nil
		local ref = nil

		if fFlagLuaAppLayoutParamsInContext then
			state2, setState2 = React.useState(nil)
		else
			ref = React.useRef(nil)
		end

		local v12 = if fFlagLuaAppLayoutParamsInContext then useCollectionLayoutConfig(state2) else nil

		local useSduiContextFromRoduxAndProcessConfigs = module2.useSduiContextFromRoduxAndProcessConfigs

		if not fFlagLuaAppLayoutParamsInContext then
			v12 = nil
		end

		local v14 = useSduiContextFromRoduxAndProcessConfigs(
			searchPage,
			v12,
			`{searchPage}_{props.searchUuid}`
		)

		local createElement = React.createElement

		if state then
			v9 = retrievalStatus.Done
		end

		return createElement(loadingStateContainer, {
			dataStatus = v9,
			renderOnFailed = function()
				return React.createElement(emptyState, {
					onActivated = v8,
					text = v5.requestFailed
				})
			end,
			renderOnLoaded = function()
				if not (v11 and #v11 > 0) then
					return (React.createElement(emptyState, {
						icon = iconsstatusoof_xlarge,
						text = v5.noResultsFound
					}))
				end

				local createElement2 = React.createElement
				local v18 = {
					topPadding = size_600,
					pageContext = searchPage,
					refresh = v8,
					omniFeedItems = v11,
					createEndOfScrollElement = true,
					onScrollDirectionChanged = props.onScrollDirectionChanged,
					impressionsTag = "TOPSEARCHRESULTS_FEEDITEM_IMPRESSIONS",
					analyticsContext = "TOPSEARCH_OMNIFEED",
					scrollingFrameRef = if fFlagLuaAppLayoutParamsInContext then setState2 else ref,
					canvasTopPadding = 0,
					sduiContext = 0,
					appCompositionEnabled = 0
				}

				local v20 = if fFlagAppIaScrollAway then props.canvasTopPadding else nil
				v18.canvasTopPadding = v20
				v18.sduiContext = v14
				v18.appCompositionEnabled = fFlagLuaAppCompositionSearch and true or nil
				return (createElement2(module5, v18))
			end
		})
	end
end

return TopResultsSearchPage
