local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local colorMode = Foundation.Enums.ColorMode
local Style = require("@game/CorePackages/Workspace/Packages/Style")
local constants = Style.Constants
local uiModeStyleProvider = Style.UiModeStyleProvider
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local useRoactService = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useRoactService
local RoactServiceTags = require("@game/CorePackages/Workspace/Packages/RoactServiceTags")
local roactNetworking = RoactServiceTags.RoactNetworking
local roactAnalytics = RoactServiceTags.RoactAnalytics
local appAppLifecycleObserverService = RoactServiceTags.AppAppLifecycleObserverService
local appLinking = RoactServiceTags.AppLinking

local module3 = require("@luauforge/bundled/gvA")

local module4 = require("@luauforge/bundled/gNN")

local module5 = require("@luauforge/bundled/gPr")
local module6 = require("@luauforge/bundled/gPs")
local module7 = require("@luauforge/bundled/eyU")
local module8 = require("@luauforge/bundled/gvz")
local module9 = require("@luauforge/bundled/gvG")

local module10 = require("@luauforge/bundled/gPu")

local module11 = require("@luauforge/bundled/gPv")

local module12 = require("@luauforge/bundled/gPw")
local module13 = require("@luauforge/bundled/gNO")
local module14 = require("@luauforge/bundled/gPx")

local module15 = require("@luauforge/bundled/gNM")
local module16 = require("@luauforge/bundled/gPy")
local module17 = require("@luauforge/bundled/gPz")
local pioneerBackgroundFill = require("@luauforge/bundled/gLI").Components.PioneerBackgroundFill
local module18 = require("@luauforge/bundled/gPA")
local pioneerAgeRestrictedView = module18.PioneerAgeRestrictedView
local blockedState = module18.BlockedState
local module19 = require("@luauforge/bundled/gPB")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagUseSignalsForAuthenticationStatus = SharedFlags.FFlagUseSignalsForAuthenticationStatus
local fFlagPioneerPreLaunchPlayabilityCheck = SharedFlags.FFlagPioneerPreLaunchPlayabilityCheck
local fFlagPioneerLeaveLogsOut = SharedFlags.FFlagPioneerLeaveLogsOut
local fFlagPioneerBackgroundFillsDeviceInsets = SharedFlags.FFlagPioneerBackgroundFillsDeviceInsets
local getAuthenticationStatusStore

if fFlagUseSignalsForAuthenticationStatus then
	getAuthenticationStatusStore = require("@luauforge/bundled/gvy").GetAuthenticationStatusStore
else
	getAuthenticationStatusStore = nil
end

local v5 = if module12 then require("@luauforge/bundled/gOz") else nil

local user = if module12 then require("@game/CorePackages/Workspace/Packages/AuthCommon").Thunks.User else nil

local v6 = {
	fae_leave = blockedState.FaeDownAge,
	join_deny = blockedState.SignInBlocked
}

local function selectIsUserLoggedIn(p2): boolean
	return p2.AuthenticationStatus.status == module3.LOGGED_IN
end

local function PioneerPostAuthPage()
	local v7 = useDispatch()

	local v8 = if module14 or module15 then useTokens() else nil

	local v9 = useRoactService(roactNetworking)
	local v10 = useRoactService(roactAnalytics)

	local v11 = if module13 then useRoactService(appAppLifecycleObserverService) else nil

	local v12 = if module15 and module16 then useRoactService(appLinking) else nil
	local v13

	if fFlagUseSignalsForAuthenticationStatus then
		v13 = useSignalState(getAuthenticationStatusStore(false).getStatus) == module3.LOGGED_IN
	else
		v13 = useSelector(selectIsUserLoggedIn)
	end

	local state, setState = React.useState(nil)

	local v14 = React.useCallback(function(p2)
		module19.reportBlocked(p2)
		setState(p2)
	end, {})
	local v15

	if module15 then
		v15 = React.useCallback(function()
			if state == nil or not (v13 and module4.beginBlockedLogout()) then
				return
			end

			module19.reportAction(state, "log_out")
			v7(module8(v9, GuiService, module9.PioneerBlockedLogOut))
		end, { state, v13, v7, v9 })
	end

	local v16

	if module15 and module16 then
		v16 = React.useCallback(function()
			if state == nil or v12 == nil then
				return
			end

			local v17 = state
			module19.reportAction(v17, "browse_on_roblox")

			v12:openURL(module17):catch(function(): boolean
				return false
			end):andThen(function(p2)
				if not p2 then
					module19.reportLinkOutFailed(v17)
				end
			end)
		end, { state, v12 })
	end

	local state2, setState2 = React.useState(nil)
	local v17 = module12 and state == "fae_leave"
	React.useEffect(function()
		if v17 and v13 then
			local flag = true

			task.spawn(function()
				local availability = v5.Eligibility.getAvailability(v5.AccountUpgradeFlow.PioneerU13)

				if flag then
					setState2(function(p2)
						if p2 then
							return p2
						end

						if availability.granted then
							return "Form"
						end

						p2 = "Done"
						return p2
					end)
				end
			end)

			return function()
				flag = false
			end
		end

		return nil
	end, { v17, v13 })

	React.useEffect(function()
		if v17 and v13 then
			local thread = task.delay(10, function()
				setState2(function(value)
					return value or "Done"
				end)
			end)

			return function()
				pcall(task.cancel, thread)
			end
		end

		return nil
	end, { v17, v13 })

	local v18 = React.useCallback(function()
		setState2("Done")
	end, {})
	local v19 = v17 and state2 == "Form"
	local v20 = not (state == nil) and (not v17 or state2 == "Done")

	local v21 = React.useMemo(function()
		if v19 then
			return user.fromLocalStorage().username
		end

		return nil
	end, { v19 })

	React.useEffect(function()
		module4.onMount()
	end, {})

	React.useEffect(function()
		return module4.connect(v9)
	end, { v9 })

	if fFlagPioneerLeaveLogsOut then
		React.useEffect(function()
			local function logOutIfRequested()
				if module4.takeLogoutRequest() then
					v7(module8(v9, GuiService, module9.PioneerLeaveExperience))
				end
			end

			if module4.takeLogoutRequest() then
				v7(module8(v9, GuiService, module9.PioneerLeaveExperience))
			end

			return module4.onLogoutRequested(logOutIfRequested)
		end, { v7, v9 })
	end

	local state3, setState3

	if module13 then
		state3, setState3 = React.useState(0)
	else
		setState3 = nil
	end

	if module13 then
		React.useEffect(function()
			local v22 = false
			local function requestRejoinIfVisible()
				if not v22 and module4.isRejoinPending() then
					module4.clearJoinKickedOff()
					setState3(function(p2)
						return p2 + 1
					end)
				end
			end

			local connections = {}

			if v11 and v11.OnHide and v11.OnUnhide then
				table.insert(connections, v11.OnHide:Connect(function()
					v22 = true
				end))

				table.insert(connections, v11.OnUnhide:Connect(function()
					v22 = false

					if not v22 and module4.isRejoinPending() then
						module4.clearJoinKickedOff()
						setState3(function(p2)
							return p2 + 1
						end)
					end
				end))
			end

			local v23 = module4.onRejoinPending(requestRejoinIfVisible)

			return function()
				v23()

				for k, connection in connections do
					connection:Disconnect()
				end
			end
		end, { v11 })
	end

	React.useEffect(function()
		if not v9 or not v13 or module4.hasKickedOffJoin() then
			return
		end

		local v22 = module13 and module4.isRejoinPending()
		module4.markJoinKickedOff()

		if not fFlagPioneerPreLaunchPlayabilityCheck then
			module5(v7, v9, v10)
			return
		end

		local function showGenericError()
			v7(module7({ HttpError = Enum.HttpError.OK }))
		end

		local function keepRejoinPending()
			if v22 then
				module4.restoreRejoinPending()
			end
		end

		local v23 = not module15 and 0 or module4.getSignInGeneration()

		module6(v7, v9, v10, {
			onBlocked = function(p2)
				if module15 then
					local v24 = {
						source = p2 == "AccountRestricted" and "join_deny" or "join_ineligible",
						playabilityStatus = p2
					}

					if module4.denyJoin(v24, v23) then
						module19.reportBlocked(v24.source, v24.playabilityStatus)
					end
				else
					if module11 and p2 == "AccountRestricted" then
						v14("join_deny")
						return
					end

					if v22 then
						module4.restoreRejoinPending()
					end

					v7(module7({ HttpError = Enum.HttpError.OK }))
				end
			end,
			onComplianceError = function()
				if v22 then
					module4.restoreRejoinPending()
				end

				v7(module7({ HttpError = Enum.HttpError.OK }))
			end
		})
	end, { v7, v9, v10, v13, v14, state3 })

	if module15 then
		React.useEffect(function()
			local joinDenial = module4.getJoinDenial()

			if joinDenial ~= nil then
				setState(joinDenial.source)
			end

			return module4.onJoinDenied(function(p2)
				setState(p2.source)
			end)
		end, {})
	end

	React.useEffect(function()
		if not module10 then
			return nil
		end

		if module4.getBlockedReason() ~= nil then
			v14("fae_leave")
		end

		return module4.onBlocked(function()
			v14("fae_leave")
		end)
	end, { v14 })

	React.useEffect(function()
		if v20 and state ~= nil then
			module19.reportInterstitialImpression(state)
		end
	end, { v20, state })
	local v22

	if v20 and state ~= nil then
		local createElement = React.createElement
		local v25

		if module15 then
			v25 = if state == "join_ineligible" then blockedState.Ineligible else blockedState.AgeRestricted
		else
			v25 = v6[state]
		end

		v22 = createElement(pioneerAgeRestrictedView, {
			blockedState = v25,
			onBrowseOnRoblox = v16,
			onBack = v15
		})
	end

	local v23 = module14 or module15 and v22 ~= nil
	local createElement = React.createElement

	local v26 = if v23 and v8 then v8.Color.Extended.Black.Black_100 else nil

	local v28 = if fFlagPioneerBackgroundFillsDeviceInsets then React.createElement(pioneerBackgroundFill, {
		usesThemeSurface = not v23,
		testId = "pioneer-post-auth-background-fill"
	}) else nil

	local v29 = if v19 then React.createElement(v5.AccountUpgradeAppShellFlow, {
		flow = v5.AccountUpgradeFlow.PioneerU13,
		currentUsername = v21,
		onComplete = v18,
		onUnrecoverableFailure = v18
	}) else nil

	if module15 and v22 then
		v22 = React.createElement(uiModeStyleProvider, {
			style = { themeName = colorMode.Dark, fontName = constants.FontName.Gotham }
		}, { Dialog = v22 })
	end

	return createElement(view, {
		tag = {
			["size-full"] = true,
			["bg-surface-0"] = not v23
		},
		backgroundStyle = v26,
		testId = (module14 or module15) and "pioneer-post-auth-page" or nil
	}, { BackgroundFill = v28, AccountUpgradeForm = v29, BlockedDialog = v22 })
end

return PioneerPostAuthPage
