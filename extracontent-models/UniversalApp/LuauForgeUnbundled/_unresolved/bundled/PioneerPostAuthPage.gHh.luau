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

local module3 = require("@luauforge/bundled/goA")

local module4 = require("@luauforge/bundled/gDM")

local module5 = require("@luauforge/bundled/gHi")
local module6 = require("@luauforge/bundled/gHj")
local module7 = require("@luauforge/bundled/eoK")
local module8 = require("@luauforge/bundled/goz")
local module9 = require("@luauforge/bundled/goG")

local module10 = require("@luauforge/bundled/gHl")

local module11 = require("@luauforge/bundled/gHm")

local module12 = require("@luauforge/bundled/gHn")
local module13 = require("@luauforge/bundled/gDN")
local module14 = require("@luauforge/bundled/gHo")

local module15 = require("@luauforge/bundled/gDL")
local module16 = require("@luauforge/bundled/gHp")
local pioneerAgeRestrictedView = module16.PioneerAgeRestrictedView
local blockedState = module16.BlockedState
local module17 = require("@luauforge/bundled/gHq")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagUseSignalsForAuthenticationStatus = SharedFlags.FFlagUseSignalsForAuthenticationStatus
local fFlagPioneerPreLaunchPlayabilityCheck = SharedFlags.FFlagPioneerPreLaunchPlayabilityCheck
local fFlagPioneerLeaveLogsOut = SharedFlags.FFlagPioneerLeaveLogsOut
local getAuthenticationStatusStore

if fFlagUseSignalsForAuthenticationStatus then
	getAuthenticationStatusStore = require("@luauforge/bundled/goy").GetAuthenticationStatusStore
else
	getAuthenticationStatusStore = nil
end

local v5 = if module12 then require("@luauforge/bundled/gEy") else nil

local user = if module12 then require("@game/CorePackages/Workspace/Packages/AuthCommon").Thunks.User else nil

local v6 = {
	fae_leave = blockedState.FaeDownAge,
	join_deny = blockedState.SignInBlocked
}

local function noop() end

local function selectIsUserLoggedIn(p2): boolean
	return p2.AuthenticationStatus.status == module3.LOGGED_IN
end

local function PioneerPostAuthPage()
	local v7 = useDispatch()

	local v8 = if module14 or module15 then useTokens() else nil

	local v9 = useRoactService(roactNetworking)
	local v10 = useRoactService(roactAnalytics)

	local v11 = if module13 then useRoactService(appAppLifecycleObserverService) else nil
	local v12

	if fFlagUseSignalsForAuthenticationStatus then
		v12 = useSignalState(getAuthenticationStatusStore(false).getStatus) == module3.LOGGED_IN
	else
		v12 = useSelector(selectIsUserLoggedIn)
	end

	local state, setState = React.useState(nil)

	local v13 = React.useCallback(function(p2)
		module17.reportBlocked(p2)
		setState(p2)
	end, {})
	local v14

	if module15 then
		v14 = React.useCallback(function()
			if state == nil or not (v12 and module4.beginBlockedLogout()) then
				return
			end

			module17.reportAction(state, "log_out")
			v7(module8(v9, GuiService, module9.PioneerBlockedLogOut))
		end, { state, v12, v7, v9 })
	end

	local state2, setState2 = React.useState(nil)
	local v15 = module12 and state == "fae_leave"
	React.useEffect(function()
		if v15 and v12 then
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
	end, { v15, v12 })

	React.useEffect(function()
		if v15 and v12 then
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
	end, { v15, v12 })

	local v16 = React.useCallback(function()
		setState2("Done")
	end, {})
	local v17 = v15 and state2 == "Form"
	local v18 = not (state == nil) and (not v15 or state2 == "Done")

	local v19 = React.useMemo(function()
		if v17 then
			return user.fromLocalStorage().username
		end

		return nil
	end, { v17 })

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
			local v20 = false
			local function requestRejoinIfVisible()
				if not v20 and module4.isRejoinPending() then
					module4.clearJoinKickedOff()
					setState3(function(p2)
						return p2 + 1
					end)
				end
			end

			local connections = {}

			if v11 and v11.OnHide and v11.OnUnhide then
				table.insert(connections, v11.OnHide:Connect(function()
					v20 = true
				end))

				table.insert(connections, v11.OnUnhide:Connect(function()
					v20 = false

					if not v20 and module4.isRejoinPending() then
						module4.clearJoinKickedOff()
						setState3(function(p2)
							return p2 + 1
						end)
					end
				end))
			end

			local v21 = module4.onRejoinPending(requestRejoinIfVisible)

			return function()
				v21()

				for k, connection in connections do
					connection:Disconnect()
				end
			end
		end, { v11 })
	end

	React.useEffect(function()
		if not v9 or not v12 or module4.hasKickedOffJoin() then
			return
		end

		local v20 = module13 and module4.isRejoinPending()
		module4.markJoinKickedOff()

		if not fFlagPioneerPreLaunchPlayabilityCheck then
			module5(v7, v9, v10)
			return
		end

		local function showGenericError()
			v7(module7({ HttpError = Enum.HttpError.OK }))
		end

		local function keepRejoinPending()
			if v20 then
				module4.restoreRejoinPending()
			end
		end

		local v21 = not module15 and 0 or module4.getSignInGeneration()

		module6(v7, v9, v10, {
			onBlocked = function(p2)
				if module15 then
					local v22 = {
						source = p2 == "AccountRestricted" and "join_deny" or "join_ineligible",
						playabilityStatus = p2
					}

					if module4.denyJoin(v22, v21) then
						module17.reportBlocked(v22.source, v22.playabilityStatus)
					end
				else
					if module11 and p2 == "AccountRestricted" then
						v13("join_deny")
						return
					end

					if v20 then
						module4.restoreRejoinPending()
					end

					v7(module7({ HttpError = Enum.HttpError.OK }))
				end
			end,
			onComplianceError = function()
				if v20 then
					module4.restoreRejoinPending()
				end

				v7(module7({ HttpError = Enum.HttpError.OK }))
			end
		})
	end, { v7, v9, v10, v12, v13, state3 })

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
			v13("fae_leave")
		end

		return module4.onBlocked(function()
			v13("fae_leave")
		end)
	end, { v13 })

	React.useEffect(function()
		if v18 and state ~= nil then
			module17.reportInterstitialImpression(state)
		end
	end, { v18, state })
	local v20

	if v18 and state ~= nil then
		local createElement = React.createElement
		local v23

		if module15 then
			v23 = if state == "join_ineligible" then blockedState.Ineligible else blockedState.AgeRestricted
		else
			v23 = v6[state]
		end

		v20 = createElement(pioneerAgeRestrictedView, {
			blockedState = v23,
			onBrowseOnRoblox = if module15 then noop else nil,
			onBack = v14
		})
	end

	local v21 = module14 or module15 and v20 ~= nil
	local createElement = React.createElement

	local v24 = if v21 and v8 then v8.Color.Extended.Black.Black_100 else nil

	local v26 = if v17 then React.createElement(v5.AccountUpgradeAppShellFlow, {
		flow = v5.AccountUpgradeFlow.PioneerU13,
		currentUsername = v19,
		onComplete = v16,
		onUnrecoverableFailure = v16
	}) else nil

	if module15 and v20 then
		v20 = React.createElement(uiModeStyleProvider, {
			style = { themeName = colorMode.Dark, fontName = constants.FontName.Gotham }
		}, { Dialog = v20 })
	end

	return createElement(view, {
		tag = {
			["size-full"] = true,
			["bg-surface-0"] = not v21
		},
		backgroundStyle = v24,
		testId = (module14 or module15) and "pioneer-post-auth-page" or nil
	}, { AccountUpgradeForm = v26, BlockedDialog = v20 })
end

return PioneerPostAuthPage
