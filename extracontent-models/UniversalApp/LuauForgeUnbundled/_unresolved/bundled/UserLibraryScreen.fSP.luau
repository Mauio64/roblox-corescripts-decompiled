local module = require("@luauforge/bundled/fSQ")
local module2 = require("@luauforge/bundled/fSR")
require("@luauforge/bundled/fSS")
local module3 = require("@luauforge/bundled/fST")
local module4 = require("@luauforge/bundled/fSU")
local module5 = require("@luauforge/bundled/fSV")

local module6 = require("@luauforge/bundled/fSW")
local module7 = require("@luauforge/bundled/fSZ")
local module8 = require("@luauforge/bundled/fTb")
local module9 = require("@luauforge/bundled/fTc")
local module10 = require("@luauforge/bundled/fTf")

local compositionTags = module.CompositionTags
local sduiFeatureEntryPoint = module5.SduiFeatureEntryPoint
local sduiLoadTimer = module5.SduiLoadTimer
local sduiPageEntryPoint = module5.SduiPageEntryPoint
local sduiPageNavigationHeader = module5.SduiPageNavigationHeader
local uiStatus = module5.UiStatus
local useComponentConfig = module5.useComponentConfig
local useUiStatus = module5.useUiStatus
local text = module2.Text
local view = module2.View

local navigationEntry = module6.NavigationEntry

local function resolveScope(ownerUserId)
	if ownerUserId == nil then
		return {}
	end

	return {
		ownerUserId = not module8(ownerUserId) and 0 or tonumber(ownerUserId)
	}
end

local function navigationEntry2(libraryConfigKey, header, xy)
	return module3.createElement(sduiFeatureEntryPoint, {
		appPage = module6.SurfaceKey,
		configKey = libraryConfigKey,
		identifier = header,
		AutomaticSize = xy,
		shouldDisplayError = false,
		shouldDisplayLoading = false
	})
end

local function LibraryPage(props)
	local scope = props.scope
	local v5 = module9(scope, props.openingView)
	local libraryConfigKey = v5.libraryConfigKey

	local v6 = module10(libraryConfigKey, module6.getEntryKey(libraryConfigKey, navigationEntry.Header))

	local configKey = v5.configKey
	local v7 = useComponentConfig(libraryConfigKey, navigationEntry.Categories) ~= nil

	local v8 = useUiStatus(configKey or libraryConfigKey) == uiStatus.Resolved

	if useComponentConfig(libraryConfigKey, navigationEntry.Unavailable) == nil then
		v8 = false
	end

	local view2 = v5.view
	local subcategory = v5.subcategory
	local v9 = module3.useCallback(function()
		local loadTimer = sduiLoadTimer.createLoadTimer(module6.SurfaceKey)
		loadTimer.start("refresh")
		module7(scope, view2, subcategory, loadTimer, {
			forceRefresh = true,
			includeNavigation = not v7
		})
	end, { scope, view2, subcategory, v7 })

	local v10 = module3.useCallback(function()
		return navigationEntry2(libraryConfigKey, navigationEntry.Header, Enum.AutomaticSize.XY)
	end, { libraryConfigKey })

	local v11 = module10(configKey)

	local createElement = module3.createElement
	local v14 = {
		Header = module3.createElement(sduiPageNavigationHeader, {
			title = v6,
			contentTag = compositionTags.ContentRegion.Header,
			layoutOrder = 1,
			renderUtilities = v10,
			navButtonType = "back",
			closeCallback = props.goBack
		}),
		Categories = 0,
		Title = 0,
		Body = 0
	}
	local v15

	if v7 and not v8 then
		local createElement2 = module3.createElement
		local v17 = {
			tag = {
				[compositionTags.ContentRegion.Header] = true,
				["size-full-0 auto-y bg-surface-0"] = true
			},
			LayoutOrder = 2
		}

		local categories = navigationEntry.Categories
		v15 = createElement2(view, v17, {
			Entry = module3.createElement(sduiFeatureEntryPoint, {
				appPage = module6.SurfaceKey,
				configKey = libraryConfigKey,
				identifier = categories,
				AutomaticSize = nil,
				shouldDisplayError = false,
				shouldDisplayLoading = false
			})
		})
	end

	v14.Categories = v15
	local v16

	if v11 and not v8 then
		v16 = module3.createElement(view, {
			tag = {
				[compositionTags.ContentRegion.Header] = true,
				["size-full-0 auto-y padding-top-large bg-surface-0"] = true
			},
			LayoutOrder = 3
		}, {
			ViewTitle = module3.createElement(text, {
				tag = "size-full-0 auto-y text-heading-small text-align-x-left text-truncate-end content-emphasis",
				Text = v11
			})
		})
	end

	v14.Title = v16

	local createElement2 = module3.createElement
	local v20

	if v8 then
		local unavailable = navigationEntry.Unavailable
		v20 = module3.createElement(sduiFeatureEntryPoint, {
			appPage = module6.SurfaceKey,
			configKey = libraryConfigKey,
			identifier = unavailable,
			AutomaticSize = nil,
			shouldDisplayError = false,
			shouldDisplayLoading = false
		})
	elseif configKey then
		v20 = module3.createElement(sduiPageEntryPoint, {
			key = configKey,
			appPage = module6.SurfaceKey,
			configKey = configKey,
			pageTimer = v5.listPageTimer,
			refresh = v9,
			includeNavigationHeaderBar = false,
			contentTag = compositionTags.ContentRegion.Body
		})
	end

	v14.Body = createElement2(view, { tag = "fill size-full-0", LayoutOrder = 4 }, {
		Entry = v20
	})
	return createElement(view, { tag = "col size-full bg-surface-0" }, v14)
end

local function UserLibraryScreen(p2)
	local navigation = p2.navigation
	local v5 = navigation.getParam("extraProps", {}) or {}
	local ownerUserId = v5.ownerUserId
	local v6 = v5.initialView
	local v7 = module3.useMemo(function()
		return resolveScope(ownerUserId)
	end, { ownerUserId })

	if not (v6 and module6.OpeningViews[v6]) then
		v6 = module6.OpeningView
	end

	local v8 = module3.useCallback(function()
		navigation.dispatch(module4.Actions.back(nil))
	end, { navigation })

	return module3.createElement(LibraryPage, {
		key = module6.getLibraryConfigKey(v7),
		scope = v7,
		openingView = v6,
		goBack = v8
	})
end

return UserLibraryScreen
