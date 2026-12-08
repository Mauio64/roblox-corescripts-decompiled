local HttpService = game:GetService("HttpService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Foundation")
local AvatarExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceAnalytics")
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceNavigation")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceFlags")

local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local unifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local unifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface
local fFlagAXSearchTrendingChipLogging = AvatarExperienceFlags.FFlagAXSearchTrendingChipLogging

local useTrendingSearchQueries = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/TrendingSearchTermsWidget/useTrendingSearchQueries")

local function useTrendingSearchTermsWidgetProps(p2)
	local v5 = useTrendingSearchQueries()

	if fFlagAXSearchTrendingChipLogging then
		React.useEffect(function()
			for k, v6 in v5 do
				sendUnifiedEventLog({
					action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION,
					surface = unifiedLoggingSurface.SEARCH_LANDING_PAGE,
					elementName = "TRENDING_SEARCH_CHIP",
					elementMetadata = HttpService:JSONEncode({
						keyword = v6,
						rank = tostring(k)
					})
				})
			end
		end, { v5 })
	end

	local v6

	if fFlagAXSearchTrendingChipLogging then
		local v7 = React.useCallback(function(p3, p4)
			sendUnifiedEventLog({
				action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
				surface = unifiedLoggingSurface.SEARCH_LANDING_PAGE,
				elementName = "TRENDING_SEARCH_CHIP",
				elementMetadata = HttpService:JSONEncode({
					keyword = p3,
					rank = tostring(p4)
				})
			})

			p2.onSubmitSearch(p3)
		end, { p2.onSubmitSearch })

		v6 = React.useMemo(function()
			local result = {}

			for k, v8 in v5 do
				result[k] = {
					text = v8,
					onActivated = function()
						v7(v8, k)
					end
				}
			end

			return result
		end, { v5, v7 })
	else
		v6 = React.useMemo(function()
			local result = {}

			for k, v7 in v5 do
				result[k] = {
					text = v7,
					onActivated = function()
						p2.onSubmitSearch(v7)
					end
				}
			end

			return result
		end, { v5, p2.onSubmitSearch })
	end

	return { chips = v6 }
end

return useTrendingSearchTermsWidgetProps
