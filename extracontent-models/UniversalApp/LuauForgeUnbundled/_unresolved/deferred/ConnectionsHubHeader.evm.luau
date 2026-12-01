local appPage = require("@luauforge/deferred/evn").AppPage
local sources = require("@luauforge/deferred/evo").Analytics.Enums.Sources
local module = require("@luauforge/deferred/evj")

local module2 = require("@luauforge/deferred/evk")
local useTokens = module2.Hooks.useTokens
local view = module2.View

local getPageMargin = require("@luauforge/deferred/evp").App.Container.getPageMargin

local useScreenSize = require("@luauforge/deferred/evq").useScreenSize

local module3 = require("@luauforge/deferred/evr")
local userSearchBarButton = require("@luauforge/deferred/evs").Components.UserSearchBar.UserSearchBarButton
local socialPersonalizationSurfaceKeys = require("@luauforge/deferred/evs").Enums.SocialPersonalizationSurfaceKeys

local useNavigation = require("@luauforge/deferred/evt").useNavigation

local fFlagUserSearchResultsHeaderEnabled = require("@luauforge/deferred/evu").FFlagUserSearchResultsHeaderEnabled

local friends_AddFriends_Search = socialPersonalizationSurfaceKeys.Friends_AddFriends_Search

local function ConnectionsHubHeader()
	local v5 = useTokens()
	local v6 = useScreenSize()
	local v7 = useNavigation()

	local pageMargin = getPageMargin(v6.X)

	local size_1200 = v5.Size.Size_1200

	local v8 = module.useCallback(function()
		v7.goBack()
	end, { v7 })

	local v9 = module.useMemo(function()
		return module3.makeBackButton(v8)
	end, { v8 })

	local v10 = module.useMemo(function()
		return module.createElement(view, {
			tag = "size-0 auto-xy align-x-left",
			LayoutOrder = 1
		}, {
			button = v9()
		})
	end, { v9 })

	local v11 = module.useCallback(function()
		v7.navigate(appPage.UserSearch, {
			entryPoint = sources.ConnectionsHub,
			shouldShowUserSearchLandingPage = true,
			personalizationSettingsSurfaceKey = if fFlagUserSearchResultsHeaderEnabled then friends_AddFriends_Search else nil
		})
	end, { v7 })

	local v12 = module.useMemo(function()
		return module.createElement(
			view,
			{ tag = "size-full-0 auto-y fill align-x-center", LayoutOrder = 2 },
			{
				bar = module.createElement(userSearchBarButton, { onActivated = v11 })
			}
		)
	end, { v11 })

	return module.createElement(
		view,
		{
			tag = "row fill align-y-center gap-medium",
			Size = UDim2.new(1, 0, 0, size_1200)
		},
		{
			pageMargins = module.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, pageMargin),
				PaddingRight = UDim.new(0, pageMargin)
			}),
			backButton = v10,
			searchBar = v12
		}
	)
end

return ConnectionsHubHeader
