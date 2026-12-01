local module = require("@luauforge/deferred/esG")
local module2 = require("@luauforge/deferred/fiC")
local module3 = require("@luauforge/deferred/fiD")
local useNavigationFocus = require("@luauforge/deferred/esH").useNavigationFocus

local module4 = require("@luauforge/deferred/fiE")
local module5 = require("@luauforge/deferred/etf")
local module6 = require("@luauforge/deferred/etE")
local module7 = require("@luauforge/deferred/fil")
local module8 = require("@luauforge/deferred/fiy")
local module9 = require("@luauforge/deferred/fis")
local module10 = require("@luauforge/deferred/etL")
local module11 = require("@luauforge/deferred/etn")

local eventNames = module7.EventNames
local useDispatch = module2.Hooks.RoactRodux.useDispatch
local navigateBack = module3.Thunks.NavigateBack

local function AddSchoolUpsellContainer(p2)
	local v5 = useDispatch()
	local navigation = p2.navigation

	local v6 = useNavigationFocus()
	local v7 = if module11 then module5() else nil

	local v8 = module7.useSchoolsAnalytics()

	module.useEffect(function(): nil
		if module10 or not module9 then
			return nil
		end

		if v6 then
			v8(eventNames.AddSchoolUpsellPageLoad)
		end

		return nil
	end, { v6, v8 })

	local v9 = module.useCallback(function()
		if module9 then
			v8(eventNames.AddSchoolUpsellContinueClick)
		end

		navigation.replace(module6.VerifyEmail)
	end, { navigation, v8 })

	local v10 = module.useCallback(function()
		if navigation.isFocused() then
			v5(navigateBack())
		end
	end, { navigation, v5 })

	local createElement = module.createElement
	local v13 = if module11 and v6 then v7 ~= nil else v6
	local element = createElement(module4, {
		isOpen = v13,
		onContinue = v9,
		onClose = v10,
		isCollegeCopy = if module11 then v7 else nil
	})

	if not (module10 and module9) then
		return element
	end

	local createElement2 = module.createElement
	local fragment = module.Fragment
	local createElement3 = module.createElement
	local v18 = { eventName = eventNames.AddSchoolUpsellPageLoad, isReady = 0 }
	local v19 = if module11 then v7 ~= nil else nil
	v18.isReady = v19
	return createElement2(fragment, nil, {
		PageLoad = createElement3(module8, v18),
		Page = element
	})
end

return AddSchoolUpsellContainer
