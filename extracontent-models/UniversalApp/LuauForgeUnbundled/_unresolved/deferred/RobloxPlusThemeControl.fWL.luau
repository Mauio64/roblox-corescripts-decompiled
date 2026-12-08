local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)

local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local module = require("@luauforge/bundled/fWC")
local surfaceName = module.SurfaceName
local surfaceContext = module.SurfaceContext

local module2 = require("@luauforge/bundled/fQG")
local module3 = require("@luauforge/bundled/fWM")
local module4 = require("@luauforge/bundled/fQE")
local module5 = require("@luauforge/deferred/fWP")
local module6 = require("@luauforge/bundled/fVO")

local module7 = require("@luauforge/deferred/fWU")
local module8 = require("@luauforge/bundled/fVR")

local feedbackAlert = Foundation.FeedbackAlert

local alertSeverity = Foundation.Enums.AlertSeverity

local function handleSubscribe()
	module.initiateRobloxSubscriptionPurchase(
		nil,
		nil,
		nil,
		surfaceName.SettingsAppThemeUpsell,
		surfaceContext.InApp
	)
end

local function handleSubscribeWithPurchaseFlowUuid(current)
	module.initiateRobloxSubscriptionPurchase(
		nil,
		nil,
		nil,
		surfaceName.SettingsAppThemeUpsell,
		surfaceContext.InApp,
		nil,
		{
			clientSessionId = {
				clientSessionIdType = module.PurchaseClientSessionIdType.PurchaseFlowUUID,
				clientSessionId = current
			}
		}
	)
end

local function getThemeSelectedAction(p2, canChangeRobloxPlusTheme, p3, persistedThemeKey)
	if canChangeRobloxPlusTheme then
		return module6.ThemeSelectedAction.AccountSave
	end

	if
		module3.getThemeAccess(p2, false, p3) == module3.ThemeAccess.Device
		or p2 == module2.Default and persistedThemeKey ~= nil
	then
		return module6.ThemeSelectedAction.DeviceSave
	end

	if p2 == module2.Default then
		return module6.ThemeSelectedAction.ClearPreview
	end

	return module6.ThemeSelectedAction.Preview
end

local function RobloxPlusThemeControl(props)
	local canChangeRobloxPlusTheme = props.canChangeRobloxPlusTheme
	local setRobloxPlusTheme = props.setRobloxPlusTheme
	local reportSubscribeClick = props.reportSubscribeClick
	local reportThemeSelected = props.reportThemeSelected

	local v5 = module4(false)
	local v6 = useSignalState(v5.getPreviewColorThemeKey)

	React.useEffect(function()
		return function()
			v5.setPreviewColorThemeKey(nil)
		end
	end, { v5 })

	local ref = if module8 then React.useRef(nil) else nil

	local ref2 = React.useRef(canChangeRobloxPlusTheme)
	React.useEffect(function()
		local current = ref2.current
		ref2.current = canChangeRobloxPlusTheme

		if not current and canChangeRobloxPlusTheme then
			local previewColorThemeKey = v5.getPreviewColorThemeKey(false)

			if previewColorThemeKey ~= nil and previewColorThemeKey ~= module2.Default then
				setRobloxPlusTheme(
					previewColorThemeKey,
					nil,
					module8 and {
						reason = module6.ThemeChangeReason.PostPurchase,
						purchaseFlowUuid = ref.current
					} or nil
				)
			end

			v5.setPreviewColorThemeKey(nil)
		end
	end, { canChangeRobloxPlusTheme, setRobloxPlusTheme, v5 })

	local v7 = props.showExclusiveThemes == false
	local function hasDeviceAccess(p2): boolean
		return not canChangeRobloxPlusTheme
			and module3.getThemeAccess(p2, false, v7) == module3.ThemeAccess.Device
	end

	local persistedThemeKey = props.persistedThemeKey
	local persistedThemeKey2

	if
		not canChangeRobloxPlusTheme
		and module3.getThemeAccess(persistedThemeKey, false, v7) == module3.ThemeAccess.Device
	then
		persistedThemeKey2 = props.persistedThemeKey
	else
		persistedThemeKey2 = nil
	end

	local v8

	if canChangeRobloxPlusTheme then
		v8 = props.persistedThemeKey
	else
		v8 = v6 or persistedThemeKey2 or module2.Default
	end

	local v9

	if module8 then
		v9 = React.useCallback(function(current)
			handleSubscribeWithPurchaseFlowUuid(current)
			ref.current = current
		end, {})
	else
		v9 = nil
	end

	local v10 = React.useCallback(function()
		if reportSubscribeClick then
			reportSubscribeClick()
		end

		if module8 then
			v9(HttpService:GenerateGUID(false))
		else
			module.initiateRobloxSubscriptionPurchase(
				nil,
				nil,
				nil,
				surfaceName.SettingsAppThemeUpsell,
				surfaceContext.InApp
			)
		end
	end, { reportSubscribeClick, v9 })

	local useCallback = React.useCallback
	local function fn(p2)
		local v11 = if module8 then HttpService:GenerateGUID(false) else nil

		if module7 and not canChangeRobloxPlusTheme and not v7 and p2 == v6 then
			if module8 then
				v9(v11)
			else
				v10()
			end
		else
			if p2 == v8 then
				return
			end

			local v12

			if module8 then
				local themeSelectedAction = getThemeSelectedAction(
					p2,
					canChangeRobloxPlusTheme,
					v7,
					persistedThemeKey2
				)
				v12 = { action = themeSelectedAction, purchaseFlowUuid = 0 }

				local v13 = if module7 and not v7 and themeSelectedAction == module6.ThemeSelectedAction.Preview then v11 else nil
				v12.purchaseFlowUuid = v13
			end

			if reportThemeSelected then
				reportThemeSelected(p2, v12)
			end

			if canChangeRobloxPlusTheme then
				setRobloxPlusTheme(p2)
			elseif
				module3.getThemeAccess(p2, false, v7) == module3.ThemeAccess.Device
				or p2 == module2.Default and persistedThemeKey2 ~= nil
			then
				v5.setPreviewColorThemeKey(nil)
				setRobloxPlusTheme(p2, true)
			else
				if module7 and not v7 and p2 ~= module2.Default then
					if module8 then
						v9(v11)
					else
						v10()
					end
				end

				local setPreviewColorThemeKey = v5.setPreviewColorThemeKey

				if p2 == module2.Default then
					p2 = nil
				end

				setPreviewColorThemeKey(p2)
			end
		end
	end

	local v12 = if module7 then v10 else nil
	local v13 = if module7 then v6 else nil
	local v15 = useCallback(fn, {
		canChangeRobloxPlusTheme,
		setRobloxPlusTheme,
		v5,
		v8,
		reportThemeSelected,
		v7,
		persistedThemeKey2,
		v12,
		v13,
		if module7 then v9 else nil
	})

	local v16 = if not (canChangeRobloxPlusTheme or module7) then React.createElement(feedbackAlert, {
		LayoutOrder = 1,
		severity = alertSeverity.Info,
		title = props.bannerTitle,
		link = { text = props.subscribeText, onActivated = v10 },
		testId = "RobloxPlusThemeControl--banner"
	}) else nil

	return React.createElement(module5, {
		LayoutOrder = props.LayoutOrder,
		themeKeys = props.themeKeys,
		themeLabels = props.themeLabels,
		selectedThemeKey = v8,
		onSelect = v15,
		columns = props.columns,
		categoryLabels = props.categoryLabels,
		isUpdating = props.isUpdating,
		robloxThemeKeys = props.robloxThemeKeys,
		exclusiveThemesLabel = props.exclusiveThemesLabel,
		newBadgeText = props.newBadgeText,
		showExclusiveThemes = props.showExclusiveThemes,
		banner = v16,
		isKidsAccount = props.isKidsAccount
	})
end

return RobloxPlusThemeControl
