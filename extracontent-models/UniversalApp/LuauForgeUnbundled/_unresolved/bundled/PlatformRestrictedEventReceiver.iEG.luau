local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local module = require("@luauforge/bundled/eAG")
local openAmpWizardContainer = module.OpenAmpWizardContainer
local useVpcLauncher = module.useVpcLauncher
local eventStreamConstants = require("@luauforge/bundled/fOK").EventStreamConstants

local getFFlagLuaAppPlatformRestrictionVPC = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagLuaAppPlatformRestrictionVPC
local fFlagUseSignalsForUserAccess = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForUserAccess

local fFlagLuaAppPlatformRestrictionsVpcUseUfo = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppPlatformRestrictionsVpcUseUfo

local useIsRestrictedBySource = if fFlagUseSignalsForUserAccess then require("@luauforge/bundled/gxE").useIsRestrictedBySource else nil

local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

local module3 = require("@luauforge/bundled/gvz")
local module4 = require("@luauforge/bundled/dZS")
local module5 = require("@luauforge/bundled/gxw")
local module6 = require("@luauforge/bundled/gzv")

local platformRestrictedPage = eventStreamConstants.Context.PlatformRestrictedPage

local function openAmpWizard(data)
	return openAmpWizardContainer(
		data.featureName,
		data.completionCallback,
		data.recourseData,
		data.entryPointEventCtx,
		data.extraParameters,
		data.nameSpace
	)
end

local function PlatformRestrictedEventReceiver(): nil
	local v5 = useDispatch()
	local v6 = if fFlagLuaAppPlatformRestrictionsVpcUseUfo then useVpcLauncher() else nil
	local v7

	if fFlagUseSignalsForUserAccess then
		v7 = useIsRestrictedBySource(module5.PlatformAccess)
	else
		v7 = useSelector(function(p2)
			return p2.UserAccess
				and p2.UserAccess.restrictionDetail
				and p2.UserAccess.restrictionDetail.source == module5.PlatformAccess
		end)
	end

	local ref = React.useRef(false)

	React.useEffect(function()
		local fFlagLuaAppPlatformRestrictionVPC = getFFlagLuaAppPlatformRestrictionVPC()

		if v7 then
			if not ref.current then
				ref.current = true
				local v8 = { LogoutThunk = module3 }

				if fFlagLuaAppPlatformRestrictionVPC then
					function v8.openVpcWizard(p2, onComplete)
						if v6 then
							v6({
								request = {
									requestType = "LiftRestriction",
									requestDetails = {
										restrictionType = "PlatformAccess"
									}
								},
								legacy = {
									featureName = "CanRequestPlatformAccessRestrictionLifting",
									completionCallback = p2,
									entryPointEventCtx = platformRestrictedPage,
									nameSpace = "account_management/VerifiedParentalConsent",
									recourseData = {
										restrictionType = "PlatformAccess"
									}
								},
								surface = platformRestrictedPage,
								onComplete = onComplete
							})
						else
							v5(openAmpWizard({
								featureName = "CanRequestPlatformAccessRestrictionLifting",
								completionCallback = p2,
								entryPointEventCtx = platformRestrictedPage,
								nameSpace = "account_management/VerifiedParentalConsent",
								recourseData = { restrictionType = "PlatformAccess" }
							}))
						end
					end
					v8.refreshUserAccess = module6
				end

				v5(module4({
					{ name = appPage.PlatformLockedPage, extraProps = v8 }
				}))
			end
		elseif fFlagLuaAppPlatformRestrictionVPC and ref.current then
			ref.current = false
			v5(module4())
		end
	end, { v7, v5, v6 })

	return nil
end

return PlatformRestrictedEventReceiver
