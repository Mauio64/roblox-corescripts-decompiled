local HttpService = game:GetService("HttpService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/React")

local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/RobloxAppEnums").AppPage

local useStyle = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/UIBlox").Core.Style.useStyle
local fullscreenPageWithSafeArea = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/AppBlox").FullscreenPageWithSafeArea

local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/Navigation").useNavigation
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/Localization").Hooks.useLocalization
local socialPersonalizationSurfaceKeys = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/SocialCommon").Enums.SocialPersonalizationSurfaceKeys

local module2 = require("@game/CorePackages/Workspace/Packages/_Index/UserSearch/UserSearch/Components/UserSearchHeaderBar")

local Analytics = require("@game/CorePackages/Workspace/Packages/_Index/UserSearch/UserSearch/Analytics")

local fFlagUserSearchResultsHeaderEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/UserSearch/SharedFlags").FFlagUserSearchResultsHeaderEnabled
local eventNames = Analytics.EventNames
local useUserSearchAnalytics = Analytics.useUserSearchAnalytics

local friends_AddFriends_Search = socialPersonalizationSurfaceKeys.Friends_AddFriends_Search

local function UserSearchScreen(p2)
	local renderUserSearchResults = p2.renderUserSearchResults

	local v5 = useNavigation()

	local v6 = useStyle()
	local tokens = v6.Tokens

	local param = v5.getParam("searchKeyword")
	local param2 = v5.getParam("shouldShowUserSearchLandingPage")
	local param3 = v5.getParam("entryPoint")
	local v7

	if fFlagUserSearchResultsHeaderEnabled then
		v7 = useLocalization({
			resultsHeaderTitle = "Feature.PlayerSearchResults.Heading.SearchResults"
		})
	end

	local resultsHeaderTitle = if fFlagUserSearchResultsHeaderEnabled then v7.resultsHeaderTitle else nil
	local v8

	if fFlagUserSearchResultsHeaderEnabled then
		v8 = v5.getParam("personalizationSettingsSurfaceKey") or friends_AddFriends_Search
	else
		v8 = nil
	end

	local ref = React.useRef(HttpService:GenerateGUID(false))
	local v9 = useUserSearchAnalytics({
		currentPage = param3,
		userSearchSessionId = ref.current
	})

	React.useEffect(function()
		if param2 then
			v9.fireAnalyticsEvent(eventNames.UserSearchBarOpen)
		end
	end, {})

	local function fn(p3)
		v5.replace(appPage.UserSearch, {
			searchKeyword = p3,
			entryPoint = param3,
			personalizationSettingsSurfaceKey = if fFlagUserSearchResultsHeaderEnabled then v8 else nil
		})

		v9.fireAnalyticsEvent(eventNames.UserSearchBarSubmit, { kwd = p3 })
	end

	local v12 = React.useCallback(fn, { param3, if fFlagUserSearchResultsHeaderEnabled then v8 else nil })

	local v13 = React.useCallback(function()
		v5.pop()

		v9.fireAnalyticsEvent(eventNames.UserSearchBarCancel)
	end, {})

	local useMemo = React.useMemo
	local function fn2()
		return renderUserSearchResults({
			searchKeyword = param,
			shouldShowUserSearchLandingPage = param2,
			searchUuid = ref.current,
			resultsHeaderTitle = if fFlagUserSearchResultsHeaderEnabled then resultsHeaderTitle else nil,
			personalizationSettingsSurfaceKey = if fFlagUserSearchResultsHeaderEnabled then v8 else nil
		})
	end

	local v15 = if fFlagUserSearchResultsHeaderEnabled then resultsHeaderTitle else nil
	local v17 = useMemo(fn2, {
		param,
		param2,
		ref,
		v15,
		if fFlagUserSearchResultsHeaderEnabled then v8 else nil
	})

	return React.createElement(
		fullscreenPageWithSafeArea,
		{
			includeStatusBar = true,
			BackgroundColor3 = v6.Theme.BackgroundDefault.Color,
			BackgroundTransparency = v6.Theme.BackgroundDefault.Transparency,
			buttonRef = p2.containerRef
		},
		{
			UserSearchHeaderBar = React.createElement(module2, {
				searchKeyword = param,
				focusOnSearchInput = param2,
				onSubmitSearch = v12,
				onBackClick = v13,
				headerHeight = tokens.Size.Size_1200
			}),
			PageContent = React.createElement("Frame", {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 0, 0, tokens.Size.Size_1200),
				Size = UDim2.new(1, 0, 1, -tokens.Size.Size_1200)
			}, { UserSearchPage = v17 })
		}
	)
end

return UserSearchScreen
