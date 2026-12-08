local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local emptyState = UIBlox.App.Indicator.EmptyState
local loadingStateContainer = UIBlox.App.Container.LoadingStateContainer
local retrievalStatus = UIBlox.App.Loading.Enum.RetrievalStatus
local t = require(CorePackages.Packages.t)
local roactNetworking = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").RoactNetworking
local React = require(CorePackages.Packages.React)
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local usePrevious = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.usePrevious
local useScreenSize = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useScreenSize
local useRoactService = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useRoactService
local validateProps = require("@luauforge/bundled/eza").validateProps
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage

local modules = require("@luauforge/bundled/dDf").Modules
local setSearchInGamesStatus = modules.LuaApp.Actions.SetSearchInGamesStatus
local searchRetrievalStatus = modules.LuaApp.Enum.SearchRetrievalStatus
local apiFetchGameSearchResults = modules.LuaApp.Thunks.Search.ApiFetchGameSearchResults
local removeTextSearchResults = modules.LuaApp.Actions.RemoveTextSearchResults

local module = require("@luauforge/deferred/ika")
local module2 = require("@luauforge/deferred/eyQ")
local module3 = require("@luauforge/bundled/ikk")

local fFlagAppIaScrollAway = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAppIaScrollAway
local module4 = require("@luauforge/deferred/ijV")
local module5 = require("@luauforge/deferred/ikj")

local strictInterface = t.strictInterface
local v5 = {
	searchUuid = t.string,
	omniSearchUuid = t.optional(t.string),
	searchParameters = t.table,
	onScrollDirectionChanged = t.optional(t.callback),
	isRoutedFromAutoSearch = t.optional(t.boolean),
	canvasTopPadding = 0
}
local v6 = if fFlagAppIaScrollAway then t.optional(t.number) else nil
v5.canvasTopPadding = v6
local v7 = strictInterface(v5)

return function(props)
	validateProps(v7, props)

	local searchUuid = props.searchUuid
	local omniSearchUuid = props.omniSearchUuid
	local searchParameters = props.searchParameters

	local state, setState = React.useState(false)
	local v8 = useRoactService(roactNetworking)
	local v9 = useDispatch()

	local v10 = useScreenSize()

	local v11 = useLocalization({
		noResultsText = "CommonUI.Controls.NoResultsFound",
		failedMessage = "Feature.EmptyStatePage.Message.NoInternet"
	})
	local v12

	if module5 then
		v12 = useSelector(function(p2): boolean
			return props.isRoutedFromAutoSearch == true
				and module2(p2, searchParameters.searchKeyword) == searchRetrievalStatus.Done
				and p2.Search.SearchesInGames[searchUuid] == nil
		end)
	else
		v12 = false
	end

	local v13 = props.isRoutedFromAutoSearch and not v12

	local v14 = useSelector(function(p2)
		local v15

		if v13 then
			v15 = module2(p2, searchParameters.searchKeyword)
		else
			v15 = p2.RequestsStatus.SearchesInGamesStatus[searchUuid] or searchRetrievalStatus.NotStarted
		end

		if v15 == searchRetrievalStatus.Removed then
			v15 = searchRetrievalStatus.NotStarted
		end

		return v15
	end)

	local v15 = useSelector(function(p2)
		return p2.Search.SearchesInGames[searchUuid]
	end)

	local v16 = useSelector(function(p2)
		return p2.Personalization.OrderedOmniItems[appPage.SearchPage]
			and p2.Personalization.OrderedOmniItems[appPage.SearchPage][searchUuid]
			and p2.Personalization.OrderedOmniItems[appPage.SearchPage][searchUuid].allItems
			or nil
	end)

	local paginationMethod = v15 and v15.paginationMethod

	local v17 = React.useCallback(function()
		if not v13 then
			v9(apiFetchGameSearchResults(v8, {
				searchKeyword = searchParameters.searchKeyword,
				searchUuid = searchUuid,
				omniSearchUuid = omniSearchUuid,
				isAppend = false
			})):catch(function(p2)
				warn(`Error fetching game search results: {p2}`)
			end)
		elseif v14 == searchRetrievalStatus.Done then
			setState(true)
		end
	end, { v13, v14, searchUuid, omniSearchUuid, searchParameters.searchKeyword, v8 })

	React.useEffect(function()
		v17()
	end, {})

	React.useEffect(function()
		return function()
			v9(module3(searchUuid))
			v9(setSearchInGamesStatus(searchUuid, searchRetrievalStatus.Removed))
			v9(removeTextSearchResults(searchUuid))
		end
	end, { searchUuid })

	local v18 = usePrevious(v14)
	React.useEffect(function()
		if v14 ~= v18 then
			if v14 == searchRetrievalStatus.Done then
				setState(true)
			elseif v14 == searchRetrievalStatus.NotStarted or v14 == searchRetrievalStatus.Failed then
				setState(false)
			end
		end
	end, { v14, v18 })

	local noResultsText = v11.noResultsText
	local useCallback = React.useCallback
	local function fn()
		if not v16 or #v16 == 0 then
			return React.createElement(emptyState, { text = noResultsText })
		end

		local createElement = React.createElement
		local v20 = {
			searchUuid = searchUuid,
			omniSearchUuid = omniSearchUuid,
			createEndOfScrollElement = 0,
			onScrollDirectionChanged = 0,
			paginationMethod = 0,
			canvasTopPadding = 0
		}

		local v21 = if module5 then not (v15 == nil) and v15.hasMoreRows else v15.hasMoreRows
		v20.createEndOfScrollElement = not v21

		v20.onScrollDirectionChanged = props.onScrollDirectionChanged
		v20.paginationMethod = paginationMethod
		local v22 = if fFlagAppIaScrollAway then props.canvasTopPadding else nil
		v20.canvasTopPadding = v22
		return createElement(module, v20)
	end

	local onScrollDirectionChanged = props.onScrollDirectionChanged

	local v20 = if module4 and fFlagAppIaScrollAway then props.canvasTopPadding else nil
	local v21 = useCallback(fn, {
		v15,
		searchUuid,
		omniSearchUuid,
		onScrollDirectionChanged,
		v10,
		noResultsText,
		paginationMethod,
		v16,
		v20
	})

	local failedMessage = v11.failedMessage
	local v22 = React.useCallback(function()
		return React.createElement(emptyState, {
			onActivated = v17,
			text = failedMessage
		})
	end, { v17, failedMessage })

	return React.createElement(loadingStateContainer, {
		dataStatus = retrievalStatus.fromRawValue(v14),
		renderOnLoading = state and v21 or nil,
		renderOnFailed = v22,
		renderOnLoaded = v21
	})
end
