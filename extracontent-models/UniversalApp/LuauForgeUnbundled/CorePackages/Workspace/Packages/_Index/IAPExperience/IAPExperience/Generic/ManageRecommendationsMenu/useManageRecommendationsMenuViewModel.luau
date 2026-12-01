local React = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/React")
local AccountSettingsEntryPoints = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/AccountSettingsEntryPoints")
local UniversalAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/UniversalAppPolicy")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/Localization").Hooks.useLocalization

local getAppContext = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Utility/getAppContext")

local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Flags/FFlagPurchasePromptVLOPUpsellSettingsEntryPoint")

local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Flags/FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint")
local ManageRecommendationsInputOwner = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Generic/ManageRecommendationsMenu/ManageRecommendationsInputOwner")
require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Generic/ManageRecommendationsMenu/ManageRecommendationsMenuView")
local ManageRecommendationsSurfaceKey = require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/IAPExperience/Generic/ManageRecommendationsMenu/ManageRecommendationsSurfaceKey")

local function getVisibleSurfaceKey(p2)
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

		if p2 then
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

local function useManageRecommendationsMenuViewModel(p2)
	local v5

	if FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then
		v5 = React.useMemo(function()
			return getVisibleSurfaceKey(p2)
		end, { p2 })
	elseif React.useMemo(function()
		return getAppContext() == "IN_EXPERIENCE"
			and UniversalAppPolicy.getAppFeaturePolicies().getShowInContextPersonalizedRecommendationsInExperienceBuyRobux()
	end, {}) then
		v5 = ManageRecommendationsSurfaceKey.InExperience
	else
		v5 = nil
	end

	local v6 = v5 ~= nil
	local v7 = useLocalization({
		label = v6 and "Feature.BuyRobux.Action.ContentPersonalization" or nil
	})

	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)
	local v8 = state or state2

	React.useEffect(function()
		ManageRecommendationsInputOwner.setActive(v8)
	end, { v8 })

	React.useEffect(function()
		return ManageRecommendationsInputOwner.reset
	end, {})

	local v9 = React.useCallback(function()
		setState(function(p3): boolean
			return not p3
		end)
	end, {})

	local v10 = React.useCallback(function()
		setState(false)
	end, {})

	local v11 = React.useCallback(function()
		setState(false)

		setState2(true)
		AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
			surfaceKey = v5,
			onClosed = function()
				setState2(false)
			end
		})
	end, { v5 })

	if v6 then
		return {
			viewProps = {
				label = v7.label or "",
				isOpen = state,
				onTriggerActivated = v9,
				onDismiss = v10,
				onItemActivated = v11,
				triggerRef = ManageRecommendationsInputOwner.setTrigger
			},
			isActive = v8
		}
	end

	return nil
end

return useManageRecommendationsMenuViewModel
