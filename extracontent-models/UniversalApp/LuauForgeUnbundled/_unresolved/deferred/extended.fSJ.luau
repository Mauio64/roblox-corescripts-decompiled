local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local useEarlyIsFocused = require("@game/CorePackages/Workspace/Packages/Navigation").useEarlyIsFocused
local useNavigationProps = require("@luauforge/bundled/dPr").useNavigationProps
local useLocalUserId = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useLocalUserId
local module2 = require("@luauforge/bundled/dQH")

local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

local module3 = require("@luauforge/bundled/eAc")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagEnableGroupOverviewPane = SharedFlags.FFlagEnableGroupOverviewPane
local fFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local fFlagGroupCommunitySessionTelemetry = SharedFlags.FFlagGroupCommunitySessionTelemetry
local fFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local navigationCommands

if fFlagSignalsNavP3Dispatch then
	navigationCommands = require("@luauforge/bundled/dPr").NavigationCommands
else
	navigationCommands = nil
end

local module5 = require("@luauforge/bundled/dPm")

local module6 = require("@luauforge/deferred/fMB")
local module7 = require("@luauforge/bundled/fMH")
local module8 = require("@luauforge/deferred/fSK")
local module9 = require("@luauforge/deferred/fSL")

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
	local v9

	if fFlagEnableGroupOverviewPane and fFlagEnableGroupSidebarSdui then
		v9 = module2.Hooks.useWebViewReturn(v6)
	else
		v9 = nil
	end

	local v10

	if fFlagEnableGroupSidebarSdui or fFlagGroupCommunitySessionTelemetry then
		v10 = module2.Hooks.useFocusSignal(v7)
	else
		v10 = nil
	end

	local v11 = useLocalUserId()

	if module8 then
		React.useEffect(function()
			module9()
		end, {})
	end

	local v12 = useNavigationProps(function(p3, data)
		if fFlagEnableGroupOverviewPane then
			local v13 = {
				userId = p3,
				groupId = data.groupId,
				groupOverviewPaneSource = data.source,
				expandedBranch = 0,
				enterFrom = 0
			}
			local v14 = if fFlagEnableGroupSidebarSdui then data.expandedBranch else nil
			v13.expandedBranch = v14
			local v15 = if fFlagEnableGroupSidebarSdui then data.enterFrom else nil
			v13.enterFrom = v15
			return v13
		else
			local v14 = if fFlagEnableGroupSidebarSdui then data.enterFrom else nil
			return { userId = p3, enterFrom = v14 }
		end
	end)

	local userId = v12.userId or v11 and tostring(v11) or ""
	local v13

	if fFlagEnableGroupSidebarSdui then
		v13 = React.useCallback(function()
			v6.goBack()
		end, { v6 })
	else
		v13 = nil
	end

	local v14 = React.useCallback(function(p3)
		local v15 = { name = module5.GenericWebPage, detail = p3 }

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v15))
		else
			v5(module3(v15))
		end
	end, { v5 })

	local function fn2(p3)
		if
			fFlagEnableGroupOverviewPane
			and module2.CommunityListRouting.getShouldOpenGroupOverviewPane()
		then
			v6.navigate(groupsRoutes.GroupOverviewPane, { groupId = tostring(p3) })
		else
			v14(urlBuilder.user.group({ groupId = p3 }))
		end
	end

	local v17 = React.useCallback(fn2, { if fFlagEnableGroupOverviewPane then v6 else nil, v14 })

	local v18 = React.useCallback(function()
		v14(urlBuilder.new({ base = urlBase.WWW, path = "search/communities" })())
	end, { v14 })

	local v19 = React.useCallback(function()
		v14(urlBuilder.new({ base = urlBase.WWW, path = "communities/create" })())
	end, { v14 })

	local useMemo = React.useMemo
	local function fn3()
		local v22

		if fFlagEnableGroupOverviewPane then
			v22 = if fFlagEnableGroupSidebarSdui then v13 else v6.goBack
		end

		local v20 = {
			navigateTo = {
				previousView = v22,
				webView = v14,
				groupDetails = v17,
				seeAllGroups = v18,
				createGroup = v19
			},
			userId = userId,
			groupId = v12.groupId,
			groupOverviewPaneSource = v12.groupOverviewPaneSource,
			expandedBranch = 0,
			enterFrom = 0,
			getReturnCount = 0,
			getWebViewReturnCount = 0,
			getIsFocused = 0
		}
		local v23 = if fFlagEnableGroupSidebarSdui then v12.expandedBranch else nil
		v20.expandedBranch = v23
		local v24 = if fFlagEnableGroupSidebarSdui then v12.enterFrom else nil
		v20.enterFrom = v24
		v20.getReturnCount = v8
		v20.getWebViewReturnCount = v9
		v20.getIsFocused = v10
		return v20
	end

	local v21

	if fFlagEnableGroupOverviewPane then
		v21 = if fFlagEnableGroupSidebarSdui then v13 else v6.goBack
	end

	local groupId = if fFlagEnableGroupOverviewPane then v12.groupId else nil
	local groupOverviewPaneSource = if fFlagEnableGroupOverviewPane then v12.groupOverviewPaneSource else nil
	local expandedBranch = if fFlagEnableGroupSidebarSdui then v12.expandedBranch else nil
	local v22 = if fFlagEnableGroupSidebarSdui then v12.enterFrom else nil
	local v23 = useMemo(fn3, {
		v14,
		v21,
		v17,
		v18,
		v19,
		userId,
		groupId,
		groupOverviewPaneSource,
		expandedBranch,
		v22,
		v8,
		v9,
		v10
	})

	return React.createElement(groupsWrapperContext.Provider, { value = v23 }, {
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
