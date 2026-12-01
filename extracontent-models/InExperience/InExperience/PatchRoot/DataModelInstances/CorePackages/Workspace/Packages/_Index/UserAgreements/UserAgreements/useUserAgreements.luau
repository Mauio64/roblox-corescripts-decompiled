local parent = script:FindFirstAncestor("UserAgreements").Parent

local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local RoactUtils2 = require(parent.RoactUtils)
local useDispatch = RoactUtils2.Hooks.RoactRodux.useDispatch
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RoactServiceTags = require(parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local RoactServiceTags2 = require(parent.RoactServiceTags)
local RoactAnalytics = RoactServiceTags2.RoactAnalytics
local RoactServiceTags3 = require(parent.RoactServiceTags)
local AppAppLifecycleObserverService = RoactServiceTags3.AppAppLifecycleObserverService

local RobloxAppEnums = require(parent.RobloxAppEnums)
local LoginStatus = RobloxAppEnums.LoginStatus

local SharedFlags = require(parent.SharedFlags)
local FFlagUseSignalsForAuthenticationStatus = SharedFlags.FFlagUseSignalsForAuthenticationStatus
local getAuthenticationStatusStore

if FFlagUseSignalsForAuthenticationStatus then
	local AuthenticationStatus = require(parent.AuthenticationStatus)
	getAuthenticationStatusStore = AuthenticationStatus.GetAuthenticationStatusStore
else
	getAuthenticationStatusStore = nil
end

local CentralOverlay = require(parent.CentralOverlay)
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local RobloxAppEnums2 = require(parent.RobloxAppEnums)
local CentralOverlayType = RobloxAppEnums2.CentralOverlayType
local FetchUpdatedUserAgreements = require(script.Parent.FetchUpdatedUserAgreements)

local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local SharedFlags2 = require(parent.SharedFlags)
local GetFFlagUseUpdatedVNGAgreementsWorkflow = SharedFlags2.GetFFlagUseUpdatedVNGAgreementsWorkflow

local function selectIsUserLoggedIn(p): boolean
	return p.AuthenticationStatus.status == LoginStatus.LOGGED_IN
end

local function showOverlay(callback, p, agreements, agreementAccepted)
	callback(SetCentralOverlay(p, { agreements = agreements, agreementAccepted = agreementAccepted }, {
		DisableBackButtonClose = true
	}))
end

local function shouldShowVngOverlay(items): boolean -- 1 equivalent call inferred from this helper
	for _, item in items do
		if item.action == "ConvertToVngUser" then
			return true
		end
	end

	return false
end

local function useFetchAndHandle()
	local v = useRoactService(RoactNetworking)
	local v2 = useRoactService(RoactAnalytics)
	local v3 = useDispatch()
	local v4

	if GetFFlagUseUpdatedVNGAgreementsWorkflow() then
		v4 = useAppPolicy(function(p)
			return p.getVNGFormRequired()
		end)
	else
		v4 = nil
	end

	local fn = GetFFlagUseUpdatedVNGAgreementsWorkflow() and v4 and function()
		v3(SetCentralOverlay(CentralOverlayType.VngContactInfoFormWebviewPopup, {}, {
			DisableBackButtonClose = true
		}))
	end or function() end

	return React.useCallback(function()
		if not (v and v2 and v3) then
			return
		end

		if GetFFlagUseUpdatedVNGAgreementsWorkflow() and v4 then
			v3(SetCentralOverlay(CentralOverlayType.VngComplianceLoadingPopup, {}, {
				DisableBackButtonClose = true
			}))
		end

		FetchUpdatedUserAgreements(v, v2):andThen(function(agreements)
			if agreements and #agreements ~= 0 then
				if not shouldShowVngOverlay(agreements) then -- inferred equivalent call
					showOverlay(v3, CentralOverlayType.UserAgreementsUpdatedPopup, agreements, nil)
				elseif GetFFlagUseUpdatedVNGAgreementsWorkflow() then
					showOverlay(v3, CentralOverlayType.VNGUserAgreementsPopup, agreements, fn)
				else
					showOverlay(v3, CentralOverlayType.VNGUserAgreementsPopup, agreements, function(_)
						v3(SetCentralOverlay(CentralOverlayType.VngContactInfoFormWebviewPopup, {}))
					end)
				end
			elseif GetFFlagUseUpdatedVNGAgreementsWorkflow() then
				fn()
			end
		end, function(_)
			if GetFFlagUseUpdatedVNGAgreementsWorkflow() then
				fn()
			end
		end)
	end, { v, v2, v3 })
end

local function useFetchOnForegrounded()
	local v = useRoactService(AppAppLifecycleObserverService)
	local v2

	if FFlagUseSignalsForAuthenticationStatus then
		v2 = useSignalState(getAuthenticationStatusStore(false).getStatus) == LoginStatus.LOGGED_IN
	else
		v2 = useSelector(selectIsUserLoggedIn)
	end

	local v3 = useFetchAndHandle()

	React.useEffect(function()
		if v and v2 then
			local onBecomeActiveConnection = v.OnBecomeActive:Connect(v3)
			return function()
				onBecomeActiveConnection:Disconnect()
			end
		end
	end, { v, v2, v3 })
end

local function useFetchOnUserChanged()
	local v = useFetchAndHandle()
	local v2

	if FFlagUseSignalsForAuthenticationStatus then
		v2 = useSignalState(getAuthenticationStatusStore(false).getStatus) == LoginStatus.LOGGED_IN
	else
		v2 = useSelector(selectIsUserLoggedIn)
	end

	local v3 = useAppPolicy(function(p)
		return p.getCheckUserAgreementsUpdatedOnLogin()
	end)

	local state, setState = React.useState(false)

	React.useEffect(function()
		if not v2 then
			setState(false)
		elseif v3 and not state then
			setState(true)
			v()
		end
	end, { v, v2, state, v3 })
end

local function useUserAgreements()
	useFetchOnUserChanged()
	useFetchOnForegrounded()
end

return useUserAgreements
