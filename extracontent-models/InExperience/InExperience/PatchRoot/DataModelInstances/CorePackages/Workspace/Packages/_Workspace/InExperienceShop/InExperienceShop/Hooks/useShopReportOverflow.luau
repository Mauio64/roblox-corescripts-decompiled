local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local parent = InExperienceShop.Parent

local React = require(parent.React)

require(parent.GenericAbuseReporting.AbuseVector)

local shopOverflowConstants = require(InExperienceShop.Components.Shared.shopOverflowConstants)

local FFlagEnableContentPersonalizationForExperienceShop = require(InExperienceShop.Flags.FFlagEnableContentPersonalizationForExperienceShop)

return {
	useShopReportOverflow = function(data)
		local state, setState = React.useState(false)

		local state2, setState2 = React.useState(nil)

		local onOverflowActivated = React.useCallback(function()
			setState(function(p): boolean
				return not p
			end)
		end, {})

		local onOverflowMenuClosed = React.useCallback(function()
			setState(false)
		end, {})

		local useCallback = React.useCallback
		local function fn(p)
			setState(false)

			if
				FFlagEnableContentPersonalizationForExperienceShop
				and data.isContentPersonalizationEnabled
				and tostring(p) == shopOverflowConstants.CONTENT_PERSONALIZATION_MENU_ITEM_ID
			then
				local AccountSettingsEntryPoints = require(parent.AccountSettingsEntryPoints)
				AccountSettingsEntryPoints.openAccountSettings(
					AccountSettingsEntryPoints.Page.PersonalizedRecommendations,
					{ surfaceKey = "InExperience_Shop_RecommendedItems" }
				)
			else
				if not (tostring(p) == shopOverflowConstants.REPORT_MENU_ITEM_ID and data.isReportingEnabled) then
					return
				end

				setState2(data.buildReportSession())
			end
		end

		local isReportingEnabled = data.isReportingEnabled
		local buildReportSession = data.buildReportSession
		local v

		if FFlagEnableContentPersonalizationForExperienceShop then
			v = data.isContentPersonalizationEnabled
		end

		local onMenuItemActivated = useCallback(fn, { isReportingEnabled, buildReportSession, v })

		local onReportClose = React.useCallback(function()
			setState2(nil)
		end, {})

		local v2 = {
			isOverflowMenuOpen = state,
			reportSession = state2,
			isReportingEnabled = data.isReportingEnabled,
			onOverflowActivated = onOverflowActivated,
			onOverflowMenuClosed = onOverflowMenuClosed,
			onMenuItemActivated = onMenuItemActivated,
			onReportClose = onReportClose
		}

		if FFlagEnableContentPersonalizationForExperienceShop then
			v2.isContentPersonalizationEnabled = data.isContentPersonalizationEnabled == true
		end

		return v2
	end
}
