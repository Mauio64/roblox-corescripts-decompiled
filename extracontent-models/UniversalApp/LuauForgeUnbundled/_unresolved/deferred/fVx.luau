local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)

local module = require("@luauforge/bundled/dJS")
local module2 = require("@luauforge/deferred/fVg")
local roactServices = require("@game/CorePackages/Workspace/Packages/RoactServices").RoactServices
local appLinking = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppLinking

local module3 = require("@luauforge/deferred/fVy")
local module4 = require("@luauforge/deferred/fVA")

local t = require(CorePackages.Packages.t)
local module5 = require("@luauforge/bundled/eug")
local module6 = require("@luauforge/bundled/eyY")
local module7 = require("@luauforge/bundled/eAc")
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSignalsNavP3Dispatch
local fFlagUnifyConsoleSettingsPage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUnifyConsoleSettingsPage
local navigationCommands

if fFlagSignalsNavP3Dispatch then
	navigationCommands = require("@luauforge/bundled/dPr").NavigationCommands
else
	navigationCommands = nil
end

local roactAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").RoactAppPolicy
local module8 = require("@luauforge/deferred/fVB")
local module9 = require("@luauforge/deferred/fVo")
local module10 = require("@luauforge/bundled/eAm")
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local useTableWrappedCallbackRef = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.useTableWrappedCallbackRef
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local module12 = require("@luauforge/bundled/eai")
local module13 = require("@luauforge/deferred/fVt")
local extended = Roact.PureComponent:extend("MoreItemContainer")

extended.defaultProps = { layoutInfo = {}, eventIngest = t.any }

function extended:init()
	function self.navigateDown()
		local item = self.props.item
		local v5 = item.context.url
		local titleKey = item.context.titleKey
		local notificationType = item.context.notificationType
		local onClose = if module13 then item.context.onClose else nil

		if item.urlGenerator then
			local localUserId = self.props.localUserId

			if module9() then
				v5 = item.urlGenerator(localUserId, self.props.appPolicy)
			else
				v5 = item.urlGenerator(localUserId)
			end
		end

		local v6 = if item.getSearchParams then item.getSearchParams(self.props.formFactor) else nil

		local v7 = (titleKey or v6 or notificationType or onClose)
			and {
				titleKey = titleKey,
				searchParams = v6,
				notificationType = notificationType,
				onClose = onClose
			}
			or nil

		local v8 = item.shouldOpenInExternalBrowser and self.props.shouldUseExternalBrowserForMorePageItem()
		local v9

		if self.props.disableWebViewSupport == true then
			v9 = item.context.fallbackToExternalBrowser == true
		else
			v9 = false
		end

		if v8 or v9 then
			module8(self.props.linking, v5)
		elseif not fFlagUnifyConsoleSettingsPage or item.context.page then
			self.props.navigateDown({
				name = item.context.page,
				detail = v5,
				extraProps = v7
			})
		end

		self.props.eventIngest:sendEventDeferred("moreGridItem", "moreGridItemClick", {
			itemType = item.itemType,
			url = v5,
			localUserId = self.props.localUserId,
			source = module12 and "flyout" or "morePage"
		})
	end

	local v5 = if fFlagUnifyConsoleSettingsPage then self.props.setDefaultFocusGuiObject or Roact.createRef() else Roact.createRef()
	self.focusableButtonRef = v5
end

function extended.didMount(p2)
	local layoutInfo = p2.props.layoutInfo

	if
		not (fFlagUnifyConsoleSettingsPage and p2.props.disableAutoFocus)
		and p2.props.focusGuiObject
		and p2.focusableButtonRef
		and p2.focusableButtonRef.current
		and layoutInfo.LayoutOrder == 1
	then
		p2.props.focusGuiObject(p2.focusableButtonRef.current)
	end
end

function extended.render(props)
	local layoutInfo = props.props.layoutInfo
	local item = props.props.item

	module.isType(layoutInfo, "table", "MoreItemContainer.props.layoutInfo")
	module.isType(item, "table", "MoreItemContainer.props.item")

	if item.itemType == module2.ItemType.LogOut then
		return Roact.createElement(module3, { onActivated = props.onActivated })
	end

	local createElement = Roact.createElement

	local join = Cryo.Dictionary.join
	local v6 = {
		transparentBackground = props.props.transparentBackground,
		badgeComponent = item.badgeComponent,
		badgeCount = item.badgeCount,
		icon = 0,
		rightImage = 0,
		textKey = 0,
		testId = 0,
		TextXAlignment = 0,
		onActivated = 0,
		buttonRef = 0
	}

	local v7 = if not module12 then item.icon else nil
	v6.icon = v7
	v6.rightImage = item.rightImage
	v6.textKey = item.textKey
	v6.testId = item.itemType
	v6.TextXAlignment = item.textXAlignment
	v6.onActivated = props.navigateDown
	v6.buttonRef = props.focusableButtonRef
	return createElement(module4, join(layoutInfo, v6))
end

local v5 = RoactRodux.connect(function(p2, p3)
	return { formFactor = p2.FormFactor, localUserId = p2.LocalUserId }
end, function(callback)
	return {
		navigateDown = function(p2)
			if fFlagSignalsNavP3Dispatch then
				navigationCommands.down(navigationCommands.fromLegacyPage(p2))
			else
				callback(module7(p2))
			end
		end
	}
end)(extended)

local v6 = roactAppPolicy.connect(function(appPolicy)
	local v7 = not appPolicy.getWebViewSupport()
	local v8 = {
		shouldUseExternalBrowserForMorePageItem = appPolicy.shouldUseExternalBrowserForMorePageItem,
		disableWebViewSupport = v7,
		appPolicy = 0
	}

	if not module9() then
		appPolicy = nil
	end

	v8.appPolicy = appPolicy
	return v8
end)(v5)

local v7 = roactServices.connect({
	linking = appLinking,
	networkImpl = module6,
	eventIngest = module5
})(v6)

return function(p2)
	local v8 = useFocusGuiObject()
	local v9 = module10.useLastInputMethod()
	local v10 = Responsive.useIsSpatial()
	local v11 = (v9 == "Gamepad" or v9 == "Keyboard") and not v10

	local v13 = p2.setDefaultFocusGuiObject
	local v15 = if fFlagUnifyConsoleSettingsPage then v13 else nil
	local v16 = useTableWrappedCallbackRef(v15)
	local createElement = Roact.createElement

	local join = Cryo.Dictionary.join

	if not v11 then
		v8 = nil
	end

	if fFlagUnifyConsoleSettingsPage then
		v13 = v16
	end

	return createElement(v7, join(p2, {
		focusGuiObject = v8,
		setDefaultFocusGuiObject = v13
	}))
end
