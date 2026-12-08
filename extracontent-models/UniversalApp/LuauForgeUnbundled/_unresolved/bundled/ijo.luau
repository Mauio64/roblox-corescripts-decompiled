require("@game/CorePackages/Workspace/Packages/Navigation")
local createLazyComponent = require("@game/CorePackages/Workspace/Packages/RoactUtils").Components.createLazyComponent
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local NavigationRodux = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux")
local fFlagEnableTopSongsSort = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableTopSongsSort
local fFlagLuaAppSortDeeplinkFix = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppSortDeeplinkFix

local fFlagLuaAppBadgesSeeAllEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppBadgesSeeAllEnabled

local fFlagLuaAppBadgeDetailsEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppBadgeDetailsEnabled
local fFlagLuaAppEnableSduiHomePage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppEnableSduiHomePage

local fFlagLuaAppSduiEventDetailsEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppSduiEventDetailsEnabled

local fFlagEnableGameItemDetailsSdui = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableGameItemDetailsSdui

local fFlagLuaAppSduiLandingPageEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppSduiLandingPageEnabled

local default = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol").default

local flyoutSidePanelIXP = require("@luauforge/bundled/eaj").FlyoutSidePanelIXP

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagAppIaHomeSubTab = SharedFlags.FFlagAppIaHomeSubTab
local fFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local fFlagEnableIsChartsInSubTab = SharedFlags.FFlagEnableIsChartsInSubTab

local defineFastFlag = game:DefineFastFlag("EnableDeeplinkGamesListSplitPaneContent", false)
local fFlagSplitPaneBadgesSeeAllSupportRegion = SharedFlags.FFlagSplitPaneBadgesSeeAllSupportRegion
local fFlagSplitPaneDevStoreSeeAllSupportRegion = SharedFlags.FFlagSplitPaneDevStoreSeeAllSupportRegion
local splitPaneSlot, splitPaneVariant

if fFlagEnableSplitPane then
	splitPaneSlot = require("@luauforge/bundled/dQD").Enums.SplitPaneSlot
	splitPaneVariant = require("@luauforge/bundled/dYt").SplitPaneVariant
else
	splitPaneSlot = nil
	splitPaneVariant = nil
end

return function()
	local gamesList = appPage.GamesList
	local v7 = {
		screen = createLazyComponent(function()
			return require("@luauforge/deferred/ijp")
		end),
		navigationOptions = 0
	}

	local v9 = if fFlagEnableSplitPane then splitPaneSlot.Content else nil
	v7.navigationOptions = { enableFocusRestoration = false, splitPaneEligibility = v9 }
	local v6 = { [gamesList] = v7 }

	local experienceDetail = appPage.ExperienceDetail
	local v11 = {
		screen = createLazyComponent(function()
			return require("@luauforge/deferred/gSK")
		end),
		navigationOptions = 0
	}

	local v13 = if fFlagEnableSplitPane then splitPaneVariant.getExperienceDetailSplitPaneEligibility() else nil
	v11.navigationOptions = { splitPaneEligibility = v13 }
	local v10 = { [experienceDetail] = v11 }

	local searchPage = appPage.SearchPage
	local v15 = {
		screen = createLazyComponent(function()
			return require("@luauforge/deferred/ijN")
		end),
		navigationOptions = 0
	}

	local v17 = if fFlagEnableSplitPane then splitPaneSlot.Content else nil
	v15.navigationOptions = {
		enableFocusRestoration = false,
		splitPaneEligibility = v17
	}
	local v5 = {
		v6,
		v10,
		{ [searchPage] = v15 },
		{
			[appPage.GameFilterMenuPeekView] = {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/dMN").FilterMenuPeekView
				end),
				navigationOptions = { transparent = true, overlayEnabled = false }
			}
		}
	}

	if fFlagLuaAppSduiLandingPageEnabled then
		local v19 = {
			[appPage.SduiLandingPage] = {
				screen = createLazyComponent(function()
					return require("@luauforge/deferred/ikp").SduiLandingPage
				end)
			}
		}
		table.insert(v5, v19)
	end

	if fFlagAppIaHomeSubTab and flyoutSidePanelIXP.isHomeSubTabEnabled() then
		local v19 = {
			[NavigationRodux.Constants.HomeContainerName] = {
				getScreen = function()
					return require("@luauforge/bundled/ikF")
				end,
				navigationOptions = fFlagEnableSplitPane and {
					splitPaneEligibility = splitPaneSlot.Content
				} or nil
			}
		}
		table.insert(v5, v19)

		if fFlagEnableIsChartsInSubTab and not flyoutSidePanelIXP.isChartsInSubTab() then
			if fFlagEnableSplitPane then
				local v20 = {
					[appPage.Games] = {
						screen = createLazyComponent(function()
							return require("@luauforge/deferred/ils")
						end),
						navigationOptions = {
							splitPaneEligibility = splitPaneSlot.Content
						}
					}
				}
				table.insert(v5, v20)
			else
				local v20 = {
					[appPage.Games] = createLazyComponent(function()
						return require("@luauforge/deferred/ils")
					end)
				}
				table.insert(v5, v20)
			end
		end
	elseif fFlagEnableSplitPane then
		local v19 = {
			[appPage.Home] = {
				screen = createLazyComponent(function()
					default:logEventOnce("lazily_require_home_page")

					if fFlagLuaAppEnableSduiHomePage then
						return require("@luauforge/bundled/ikH")
					end

					return require("@luauforge/bundled/ili")
				end),
				navigationOptions = { splitPaneEligibility = splitPaneSlot.Content }
			}
		}
		table.insert(v5, v19)

		local v20 = {
			[appPage.Games] = {
				screen = createLazyComponent(function()
					return require("@luauforge/deferred/ils")
				end),
				navigationOptions = { splitPaneEligibility = splitPaneSlot.Content }
			}
		}
		table.insert(v5, v20)
	else
		local v19 = {
			[appPage.Home] = createLazyComponent(function()
				default:logEventOnce("lazily_require_home_page")

				if fFlagLuaAppEnableSduiHomePage then
					return require("@luauforge/bundled/ikH")
				end

				return require("@luauforge/bundled/ili")
			end)
		}
		table.insert(v5, v19)

		local v20 = {
			[appPage.Games] = createLazyComponent(function()
				return require("@luauforge/deferred/ils")
			end)
		}
		table.insert(v5, v20)
	end

	if fFlagLuaAppBadgesSeeAllEnabled then
		local badgesSeeAll = appPage.BadgesSeeAll
		local v20 = {
			screen = createLazyComponent(function()
				return require("@luauforge/deferred/gTr").BadgesSeeAllPage
			end),
			navigationOptions = 0
		}

		local v22 = if fFlagEnableSplitPane and fFlagSplitPaneBadgesSeeAllSupportRegion then splitPaneVariant.getBadgesSeeAllSplitPaneEligibility() else nil
		v20.navigationOptions = { splitPaneEligibility = v22 }
		local v19 = { [badgesSeeAll] = v20 }
		table.insert(v5, v19)
	end

	if fFlagLuaAppBadgeDetailsEnabled then
		local v19 = {
			[appPage.BadgeDetails] = {
				screen = createLazyComponent(function()
					return require("@luauforge/deferred/gTr").BadgeDetailsPage
				end),
				navigationOptions = { transparent = true, absorbInput = true }
			}
		}
		table.insert(v5, v19)
	end

	local devStoreSeeAll = appPage.DevStoreSeeAll
	local v20 = {
		screen = createLazyComponent(function()
			return require("@luauforge/bundled/gTs").DevStoreSeeAllPage()
		end),
		navigationOptions = 0
	}

	local v22 = if fFlagEnableSplitPane and fFlagSplitPaneDevStoreSeeAllSupportRegion then splitPaneVariant.getDevStoreSeeAllSplitPaneEligibility() else nil
	v20.navigationOptions = { splitPaneEligibility = v22 }
	local v19 = { [devStoreSeeAll] = v20 }
	table.insert(v5, v19)

	if fFlagEnableGameItemDetailsSdui then
		local v23 = {
			[appPage.GameItemDetails] = {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/gTs").GameItemDetailsPage()
				end)
			}
		}
		table.insert(v5, v23)
	end

	if fFlagLuaAppSduiEventDetailsEnabled then
		local v23 = {
			[appPage.EventDetails] = {
				screen = createLazyComponent(function()
					return require("@luauforge/deferred/gUJ").SduiEventDetailsPage
				end),
				navigationOptions = { transparent = true, absorbInput = true }
			}
		}
		table.insert(v5, v23)
	end

	if fFlagEnableTopSongsSort then
		local v23 = {
			[appPage.SongDetail] = {
				screen = createLazyComponent(function()
					return require("@luauforge/deferred/gVj").SongDetailPage
				end)
			}
		}
		table.insert(v5, v23)

		local v24 = {
			[appPage.SongList] = {
				screen = createLazyComponent(function()
					return require("@luauforge/deferred/ilA")
				end)
			}
		}
		table.insert(v5, v24)
	end

	if not fFlagLuaAppSortDeeplinkFix then
		return v5
	end

	local deeplinkGamesList = appPage.DeeplinkGamesList
	local v24 = {
		screen = createLazyComponent(function()
			return require("@luauforge/deferred/ilC")
		end),
		navigationOptions = 0
	}

	local v26 = if defineFastFlag and fFlagEnableSplitPane then splitPaneSlot.Content else nil
	v24.navigationOptions = {
		enableFocusRestoration = false,
		splitPaneEligibility = v26
	}
	local v23 = { [deeplinkGamesList] = v24 }
	table.insert(v5, v23)

	return v5
end
