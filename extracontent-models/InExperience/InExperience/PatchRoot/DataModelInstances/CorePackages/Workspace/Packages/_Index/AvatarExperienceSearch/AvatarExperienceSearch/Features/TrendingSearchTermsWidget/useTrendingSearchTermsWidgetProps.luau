local HttpService = game:GetService("HttpService")

local parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent

local React = require(parent.React)
require(parent.Foundation)
local AvatarExperienceAnalytics = require(parent.AvatarExperienceAnalytics)
local AvatarExperienceNavigation = require(parent.AvatarExperienceNavigation)
local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)

local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface
local FFlagAXSearchTrendingChipLogging = AvatarExperienceFlags.FFlagAXSearchTrendingChipLogging

local useTrendingSearchQueries = require(script.Parent.useTrendingSearchQueries)

local function useTrendingSearchTermsWidgetProps(p)
	local v = useTrendingSearchQueries()

	if FFlagAXSearchTrendingChipLogging then
		React.useEffect(function()
			for k, keyword in v do
				sendUnifiedEventLog({
					action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION,
					surface = UnifiedLoggingSurface.SEARCH_LANDING_PAGE,
					elementName = "TRENDING_SEARCH_CHIP",
					elementMetadata = HttpService:JSONEncode({
						keyword = keyword,
						rank = tostring(k)
					})
				})
			end
		end, { v })
	end

	local chips

	if FFlagAXSearchTrendingChipLogging then
		local v2 = React.useCallback(function(keyword: string, p2: number)
			sendUnifiedEventLog({
				action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
				surface = UnifiedLoggingSurface.SEARCH_LANDING_PAGE,
				elementName = "TRENDING_SEARCH_CHIP",
				elementMetadata = HttpService:JSONEncode({ keyword = keyword, rank = tostring(p2) })
			})

			p.onSubmitSearch(keyword)
		end, { p.onSubmitSearch })

		chips = React.useMemo(function()
			local result = {}

			for k, text in v do
				result[k] = {
					text = text,
					onActivated = function()
						v2(text, k)
					end
				}
			end

			return result
		end, { v, v2 })
	else
		chips = React.useMemo(function()
			local result = {}

			for k, text in v do
				result[k] = {
					text = text,
					onActivated = function()
						p.onSubmitSearch(text)
					end
				}
			end

			return result
		end, { v, p.onSubmitSearch })
	end

	return { chips = chips }
end

return useTrendingSearchTermsWidgetProps
