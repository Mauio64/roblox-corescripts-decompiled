local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local module = require("@luauforge/bundled/eao")
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local module2 = require("@luauforge/bundled/int")
local default = require("@luauforge/bundled/cgI").LinkingProtocol.default

local module3 = require("@luauforge/bundled/dMt")
local module4 = require("@luauforge/bundled/gqg")
local module5 = require("@luauforge/bundled/gXs")
local module6 = require("@luauforge/bundled/fKY")
local module7 = require("@luauforge/bundled/fRg")
local module8 = require("@luauforge/bundled/fKW")
local module9 = require("@luauforge/bundled/fRj")
local module10 = require("@luauforge/bundled/fQU")
local module11 = require("@luauforge/bundled/fQQ")
local module12 = require("@luauforge/bundled/fQS")
local module13 = require("@luauforge/bundled/fQR")
local module14 = require("@luauforge/bundled/dSb")
local module15 = require("@luauforge/bundled/fTd")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagRobloxSubscriptionOnboardingSnackbar = SharedFlags.FFlagRobloxSubscriptionOnboardingSnackbar

local module17 = require("@luauforge/bundled/fSX")

local v5 = if module17 then require("@luauforge/bundled/gmP") else nil

local colorMode = Foundation.Enums.ColorMode
local useTokens = Foundation.Hooks.useTokens

local useSignalState = SignalsReact.useSignalState

local v6 = "roblox%3A%2F%2Fnavigation%2Fplus_onboarding" .. (not module17 and "" or "%3Fsource%3D" .. v5.rowReturnSource)
local v7 = "roblox://navigation/device_preferences?callback=" .. v6
local v8 = "roblox://navigation/avatar_profile_frames?callback=" .. v6

local fFlagEditProfileFramesEnabled = module15
	and SharedFlags.FFlagEditProfileImageV2Enabled
	and SharedFlags.FFlagEditProfileFramesEnabled

local function openDeepLink(p2, callback)
	default:isURLRegistered(p2):andThen(function(p3)
		if not p3 then
			callback()
			return
		end

		if not default:isInternalDlicEnabled() then
			default:detectURL(p2)

			return
		end

		default:detectDeeplinkIntent((default:createInternalDlic(p2, default.DeepLinkSource.LuaInternal)))
	end)
end

local themeKeys = {}

for k, category in module9.Categories do
	if category.id == module9.Category.Special then
		continue
	end

	for k2, themeKey in category.themeKeys do
		table.insert(themeKeys, themeKey)
	end
end

local labels = {}

for k, label in module6.Labels do
	labels[k] = label
end

local function RobloxSubscriptionOnboardingSheetMount(p2)
	local onClose = p2.onClose
	local v9 = useDispatch()
	local v10 = module8(false)
	local v11 = useSignalState(v10.getColorThemeKey)
	local v12 = useSignalState(v10.getWriteStatus) == "Pending"
	local v13 = module10()
	local v14 = useLocalization(labels)
	local v15 = useTokens().Config.ColorMode.Name == colorMode.Light

	local v16 = module11()
	local v17 = v16.hasRobloxPlusSubscription
	local canSeeExclusiveThemes = v16.canSeeExclusiveThemes
	local v18

	if module12 then
		v17 = useSignalState(module13.RobloxSubscriptionSignals.get().getHasRobloxSubscription) == true
		v18 = v16.isKidsAccount == true
	else
		v18 = false
	end

	local v19 = v17 and canSeeExclusiveThemes
	local v21 = useSignalState((React.useMemo(function()
		local userSettingsStore = module.UserSettings.getUserSettingsStore(false)
		return Signals.createComputed(function(p3)
			return {
				status = userSettingsStore.getAccountThemeStatus(p3),
				themeKey = userSettingsStore.getAccountTheme(p3)
			}
		end)
	end, {})))
	local v22 = v19 and v21.status ~= "NotReady"

	local state, setState = React.useState(false)
	React.useEffect(function()
		if not v22 then
			return nil
		end

		local thread = task.delay(1, setState, true)
		return function()
			task.cancel(thread)
		end
	end, { v22 })

	local v23 = not v19 or v22 and (v21.themeKey == nil or (v21.themeKey == v11 or state))

	local ref = React.useRef(false)

	if v17 and v23 then
		ref.current = true
	end

	local v24 = React.useMemo(function()
		return {
			currentKey = v11,
			shuffleKeys = not canSeeExclusiveThemes and {} or themeKeys,
			getLabel = function(p3)
				return v14[p3] or p3
			end,
			getSwatchColor = function(p3)
				if module12 then
					return module7.get(p3, v15, v18)
				end

				return module7.get(p3, v15)
			end,
			isSaving = v12,
			showsThemes = canSeeExclusiveThemes,
			previewTheme = function(p3)
				if not canSeeExclusiveThemes or labels[p3] == nil then
					return
				end

				v10.setColorThemeKey(p3)
			end,
			equipTheme = function(p3, p4)
				if not canSeeExclusiveThemes or labels[p3] == nil or labels[p4] == nil then
					return
				end

				v10.setColorThemeKey(p4)
				v13(p3)
			end
		}
	end, { v10, v11, v12, v13, v14, v15, canSeeExclusiveThemes, v18 })
	local v25

	if module17 then
		v25 = React.useCallback(function()
			v5.forgetHistory()
			onClose()
		end, { onClose })
	end

	local v26 = React.useCallback(function()
		onClose()
		local v27 = v7
		local function fn()
			local v32 = if module14 then module3.Home else module3.More
			v9(module4({
				{ name = v32 },
				{ name = module3.Settings },
				{ name = module3.Accessibility }
			}, true))
		end

		default:isURLRegistered(v27):andThen(function(p3)
			if not p3 then
				fn()
				return
			end

			if not default:isInternalDlicEnabled() then
				default:detectURL(v27)

				return
			end

			default:detectDeeplinkIntent((default:createInternalDlic(
				v27,
				default.DeepLinkSource.LuaInternal
			)))
		end)
	end, { v9, onClose })

	local v27 = React.useCallback(function(p3)
		onClose()
		local function navigateDirectly()
			v9(module5(
				avatarScreen.EditProfileImage,
				{ mode = "framesOnly", initialFrameAssetId = p3 },
				true
			))
		end

		if not fFlagEditProfileFramesEnabled then
			v9(module5(
				avatarScreen.EditProfileImage,
				{ mode = "framesOnly", initialFrameAssetId = p3 },
				true
			))

			return
		end

		local v28 = v8

		if p3 then
			v28 ..= "&frameassetid=" .. p3
		end

		default:isURLRegistered(v28):andThen(function(p4)
			if not p4 then
				navigateDirectly()
				return
			end

			if not default:isInternalDlicEnabled() then
				default:detectURL(v28)

				return
			end

			default:detectDeeplinkIntent((default:createInternalDlic(
				v28,
				default.DeepLinkSource.LuaInternal
			)))
		end)
	end, { v9, onClose })

	if not ref.current then
		return nil
	end

	local createElement = React.createElement
	local robloxSubscriptionOnboardingSheetContainer = module2.RobloxSubscriptionOnboardingSheetContainer

	if not module17 then
		v25 = onClose
	end

	local v29 = if fFlagRobloxSubscriptionOnboardingSnackbar then p2.onDismiss else nil
	return createElement(robloxSubscriptionOnboardingSheetContainer, {
		theme = v24,
		onClose = v25,
		onAppThemesActivated = v26,
		onProfileFramesActivated = v27,
		onDismiss = v29
	})
end

return RobloxSubscriptionOnboardingSheetMount
