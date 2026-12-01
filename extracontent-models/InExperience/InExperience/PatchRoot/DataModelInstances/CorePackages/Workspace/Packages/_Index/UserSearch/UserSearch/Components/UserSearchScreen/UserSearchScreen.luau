local HttpService = game:GetService("HttpService")

local UserSearch = script:FindFirstAncestor("UserSearch")
local parent = UserSearch.Parent

local React = require(parent.React)

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage

local UIBlox = require(parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local AppBlox = require(parent.AppBlox)
local FullscreenPageWithSafeArea = AppBlox.FullscreenPageWithSafeArea

local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local SocialCommon = require(parent.SocialCommon)
local SocialPersonalizationSurfaceKeys = SocialCommon.Enums.SocialPersonalizationSurfaceKeys

local UserSearchHeaderBar = require(UserSearch.Components.UserSearchHeaderBar)

local Analytics = require(UserSearch.Analytics)

local SharedFlags = require(parent.SharedFlags)
local FFlagUserSearchResultsHeaderEnabled = SharedFlags.FFlagUserSearchResultsHeaderEnabled
local EventNames = Analytics.EventNames
local useUserSearchAnalytics = Analytics.useUserSearchAnalytics

local Friends_AddFriends_Search = SocialPersonalizationSurfaceKeys.Friends_AddFriends_Search

local function UserSearchScreen(p)
	local renderUserSearchResults = p.renderUserSearchResults

	local v = useNavigation()

	local v2 = useStyle()
	local tokens = v2.Tokens

	local param = v.getParam("searchKeyword")
	local param2 = v.getParam("shouldShowUserSearchLandingPage")
	local param3 = v.getParam("entryPoint")
	local v3

	if FFlagUserSearchResultsHeaderEnabled then
		v3 = useLocalization({
			resultsHeaderTitle = "Feature.PlayerSearchResults.Heading.SearchResults"
		})
	end

	local resultsHeaderTitle

	if FFlagUserSearchResultsHeaderEnabled then
		resultsHeaderTitle = v3.resultsHeaderTitle
	else
		resultsHeaderTitle = nil
	end

	local v4

	if FFlagUserSearchResultsHeaderEnabled then
		v4 = v.getParam("personalizationSettingsSurfaceKey") or Friends_AddFriends_Search
	else
		v4 = nil
	end

	local ref = React.useRef(HttpService:GenerateGUID(false))
	local v5 = useUserSearchAnalytics({ currentPage = param3, userSearchSessionId = ref.current })

	React.useEffect(function()
		if param2 then
			v5.fireAnalyticsEvent(EventNames.UserSearchBarOpen)
		end
	end, {})

	local useCallback = React.useCallback
	local function fn(p2)
		local replace = v.replace
		local userSearch = AppPage.UserSearch
		local v6 = {
			searchKeyword = p2,
			entryPoint = param3,
			personalizationSettingsSurfaceKey = nil
		}
		local personalizationSettingsSurfaceKey

		if FFlagUserSearchResultsHeaderEnabled then
			personalizationSettingsSurfaceKey = v4
		end

		v6.personalizationSettingsSurfaceKey = personalizationSettingsSurfaceKey
		replace(userSearch, v6)

		v5.fireAnalyticsEvent(EventNames.UserSearchBarSubmit, { kwd = p2 })
	end

	local v6

	if FFlagUserSearchResultsHeaderEnabled then
		v6 = v4
	end

	local onSubmitSearch = useCallback(fn, { param3, v6 })

	local onBackClick = React.useCallback(function()
		v.pop()

		v5.fireAnalyticsEvent(EventNames.UserSearchBarCancel)
	end, {})

	local useMemo = React.useMemo
	local function fn2()
		local v7 = {
			searchKeyword = param,
			shouldShowUserSearchLandingPage = param2,
			searchUuid = ref.current,
			resultsHeaderTitle = 0,
			personalizationSettingsSurfaceKey = 0
		}
		local resultsHeaderTitle2

		if FFlagUserSearchResultsHeaderEnabled then
			resultsHeaderTitle2 = resultsHeaderTitle
		end

		v7.resultsHeaderTitle = resultsHeaderTitle2
		local personalizationSettingsSurfaceKey

		if FFlagUserSearchResultsHeaderEnabled then
			personalizationSettingsSurfaceKey = v4
		end

		v7.personalizationSettingsSurfaceKey = personalizationSettingsSurfaceKey
		return renderUserSearchResults(v7)
	end

	local v7

	if FFlagUserSearchResultsHeaderEnabled then
		v7 = resultsHeaderTitle
	end

	local v8

	if FFlagUserSearchResultsHeaderEnabled then
		v8 = v4
	end

	local userSearchPage = useMemo(fn2, { param, param2, ref, v7, v8 })

	return React.createElement(
		FullscreenPageWithSafeArea,
		{
			includeStatusBar = true,
			BackgroundColor3 = v2.Theme.BackgroundDefault.Color,
			BackgroundTransparency = v2.Theme.BackgroundDefault.Transparency,
			buttonRef = p.containerRef
		},
		{
			UserSearchHeaderBar = React.createElement(UserSearchHeaderBar, {
				searchKeyword = param,
				focusOnSearchInput = param2,
				onSubmitSearch = onSubmitSearch,
				onBackClick = onBackClick,
				headerHeight = tokens.Size.Size_1200
			}),
			PageContent = React.createElement("Frame", {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 0, 0, tokens.Size.Size_1200),
				Size = UDim2.new(1, 0, 1, -tokens.Size.Size_1200)
			}, { UserSearchPage = userSearchPage })
		}
	)
end

return UserSearchScreen
