local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local useEarlyIsFocused = require("@game/CorePackages/Workspace/Packages/Navigation").useEarlyIsFocused
local useNavigationProps = require("@luauforge/bundled/dMy").useNavigationProps
local useLocalUserId = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useLocalUserId
local module2 = require("@luauforge/bundled/dNO")

local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

local module3 = require("@luauforge/bundled/epT")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagEnableGroupOverviewPane = SharedFlags.FFlagEnableGroupOverviewPane
local fFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local fFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local navigationCommands

if fFlagSignalsNavP3Dispatch then
	navigationCommands = require("@luauforge/bundled/dMy").NavigationCommands
else
	navigationCommands = nil
end

local module5 = require("@luauforge/bundled/dMt")

local module6 = require("@luauforge/deferred/fFA")
local module7 = require("@luauforge/deferred/fFG")

local UrlBuilder = require(CorePackages.Packages.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder
local urlBase = UrlBuilder.UrlBase

local groupsNavigatorWithProviders = module2.Navigation.GroupsNavigatorWithProviders
local groupsRoutes = module2.Navigation.GroupsRoutes
local groupsWrapperContext = module2.Contexts.GroupsWrapperContext

local function fn(p2)
	local v5 = useDispatch()
	local v6 = useNavigation()
	local v7

	if fFlagEnableGroupOverviewPane or fFlagEnableGroupSidebarSdui then
		v7 = useEarlyIsFocused()
	end

	local v8 = if fFlagEnableGroupSidebarSdui then module2.Hooks.useFocusReturn(v7) else nil
	local v9 = useLocalUserId()

	local v10 = useNavigationProps(function(p3, data)
		if not fFlagEnableGroupOverviewPane then
			return { userId = p3 }
		end

		local v11 = {
			userId = p3,
			groupId = data.groupId,
			groupOverviewPaneSource = data.source,
			expandedBranch = 0
		}
		local v12 = if fFlagEnableGroupSidebarSdui then data.expandedBranch else nil
		v11.expandedBranch = v12
		return v11
	end)

	local userId = v10.userId or v9 and tostring(v9) or ""
	local v11

	if fFlagEnableGroupSidebarSdui then
		v11 = React.useCallback(function()
			v6.goBack()
		end, { v6 })
	else
		v11 = nil
	end

	local v12 = React.useCallback(function(p3)
		local v13 = { name = module5.GenericWebPage, detail = p3 }

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v13))
		else
			v5(module3(v13))
		end
	end, { v5 })

	local function fn2(p3)
		if
			fFlagEnableGroupOverviewPane
			and module2.CommunityListRouting.getShouldOpenGroupOverviewPane()
		then
			v6.navigate(groupsRoutes.GroupOverviewPane, { groupId = tostring(p3) })
		else
			v12(urlBuilder.user.group({ groupId = p3 }))
		end
	end

	local v15 = React.useCallback(fn2, { if fFlagEnableGroupOverviewPane then v6 else nil, v12 })

	local v16 = React.useCallback(function()
		v12(urlBuilder.new({ base = urlBase.WWW, path = "search/communities" })())
	end, { v12 })

	local v17 = React.useCallback(function()
		v12(urlBuilder.new({ base = urlBase.WWW, path = "communities/create" })())
	end, { v12 })

	local useMemo = React.useMemo
	local function fn3()
		local v20

		if fFlagEnableGroupOverviewPane then
			v20 = if fFlagEnableGroupSidebarSdui then v11 else v6.goBack
		end

		local v18 = {
			navigateTo = {
				previousView = v20,
				webView = v12,
				groupDetails = v15,
				seeAllGroups = v16,
				createGroup = v17
			},
			userId = userId,
			groupId = v10.groupId,
			groupOverviewPaneSource = v10.groupOverviewPaneSource,
			expandedBranch = 0,
			getReturnCount = 0
		}
		local v21 = if fFlagEnableGroupSidebarSdui then v10.expandedBranch else nil
		v18.expandedBranch = v21
		v18.getReturnCount = v8
		return v18
	end

	local v19

	if fFlagEnableGroupOverviewPane then
		v19 = if fFlagEnableGroupSidebarSdui then v11 else v6.goBack
	end

	local groupId = if fFlagEnableGroupOverviewPane then v10.groupId else nil
	local groupOverviewPaneSource = if fFlagEnableGroupOverviewPane then v10.groupOverviewPaneSource else nil
	local v20 = if fFlagEnableGroupSidebarSdui then v10.expandedBranch else nil
	local v21 = useMemo(fn3, {
		v12,
		v19,
		v15,
		v16,
		v17,
		userId,
		groupId,
		groupOverviewPaneSource,
		v20,
		v8
	})

	return React.createElement(groupsWrapperContext.Provider, { value = v21 }, {
		GroupsNavigator = React.createElement(
			groupsNavigatorWithProviders,
			not fFlagEnableGroupOverviewPane and {} or p2
		),
		AndroidBackButtonNavigationHandler = React.createElement(module6, {
			disabled = if fFlagEnableGroupOverviewPane then not v7 else nil,
			canGoBackInRN = not module7(v6.state),
			navigateBackInRN = v6.pop
		})
	})
end

local extended = React.PureComponent:extend("classWrapper")
function extended.render(p2)
	return React.createElement(fn, p2.props)
end

local v5 = if fFlagEnableGroupOverviewPane then groupsNavigatorWithProviders.router else nil
extended.router = v5

return extended
