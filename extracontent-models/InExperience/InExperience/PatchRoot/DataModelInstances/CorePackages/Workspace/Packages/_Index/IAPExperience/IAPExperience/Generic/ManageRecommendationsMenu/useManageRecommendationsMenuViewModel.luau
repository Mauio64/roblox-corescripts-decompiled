local IAPExperience = script:FindFirstAncestor("IAPExperience")
local parent = IAPExperience.Parent

local React = require(parent.React)
local AccountSettingsEntryPoints = require(parent.AccountSettingsEntryPoints)
local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local getAppContext = require(IAPExperience.Utility.getAppContext)

local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = require(IAPExperience.Flags.FFlagPurchasePromptVLOPUpsellSettingsEntryPoint)

local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(IAPExperience.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)
local ManageRecommendationsInputOwner = require(script.Parent.ManageRecommendationsInputOwner)
require(script.Parent.ManageRecommendationsMenuView)
local ManageRecommendationsSurfaceKey = require(script.Parent.ManageRecommendationsSurfaceKey)

local function getVisibleSurfaceKey(flag: boolean?)
	if getAppContext() == "IN_EXPERIENCE" then
		if not FFlagPurchasePromptVLOPUpsellSettingsEntryPoint then
			return nil
		end

		if UniversalAppPolicy.getAppFeaturePolicies().getShowInContextPersonalizedRecommendationsInExperienceBuyRobux() then
			return ManageRecommendationsSurfaceKey.InExperience
		end

		return nil
	else
		local appFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies()

		if flag then
			if appFeaturePolicies.getShowInContextPersonalizedRecommendationsMarketplaceBuyRobux() then
				return ManageRecommendationsSurfaceKey.Marketplace
			end

			return nil
		elseif appFeaturePolicies.getShowInContextPersonalizedRecommendationsExperienceDetailsBuyRobux() then
			return ManageRecommendationsSurfaceKey.ExperienceDetails
		else
			return nil
		end
	end
end

local function useManageRecommendationsMenuViewModel(flag: boolean?)
	local surfaceKey

	if FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
		surfaceKey = React.useMemo(function()
			return getVisibleSurfaceKey(flag)
		end, { flag })
	elseif React.useMemo(function()
		return getAppContext() == "IN_EXPERIENCE"
			and UniversalAppPolicy.getAppFeaturePolicies().getShowInContextPersonalizedRecommendationsInExperienceBuyRobux()
	end, {}) then
		surfaceKey = ManageRecommendationsSurfaceKey.InExperience
	else
		surfaceKey = nil
	end

	local v = surfaceKey ~= nil
	local v2 = useLocalization({
		label = v and "Feature.BuyRobux.Action.ContentPersonalization" or nil
	})

	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)
	local isActive = state or state2

	React.useEffect(function()
		ManageRecommendationsInputOwner.setActive(isActive)
	end, { isActive })

	React.useEffect(function()
		return ManageRecommendationsInputOwner.reset
	end, {})

	local onTriggerActivated = React.useCallback(function()
		setState(function(p): boolean
			return not p
		end)
	end, {})

	local onDismiss = React.useCallback(function()
		setState(false)
	end, {})

	local onItemActivated = React.useCallback(function()
		setState(false)

		setState2(true)
		AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
			surfaceKey = surfaceKey,
			onClosed = function()
				setState2(false)
			end
		})
	end, { surfaceKey })

	if v then
		return {
			viewProps = {
				label = v2.label or "",
				isOpen = state,
				onTriggerActivated = onTriggerActivated,
				onDismiss = onDismiss,
				onItemActivated = onItemActivated,
				triggerRef = ManageRecommendationsInputOwner.setTrigger
			},
			isActive = isActive
		}
	end

	return nil
end

return useManageRecommendationsMenuViewModel
