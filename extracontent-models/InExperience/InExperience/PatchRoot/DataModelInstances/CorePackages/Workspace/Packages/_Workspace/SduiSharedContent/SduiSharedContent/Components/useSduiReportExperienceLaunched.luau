local parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(parent.React)

require(parent.SduiCoreSystem)

local sduiReportGamePlayIntent = require(script.Parent.sduiReportGamePlayIntent)
local GameTile = require(parent.GameTile)
local HoverTileCoordinator = GameTile.HoverTileCoordinator
local SharedFlags = require(parent.SharedFlags)
local FFlagSduiResetHoverOnExperienceLaunch = SharedFlags.FFlagSduiResetHoverOnExperienceLaunch

local function useSduiReportExperienceLaunched(sduiContext, analyticsContext, universeId: string, placeId: string?, rootPlaceId: string?, appliedFilters, launchData: string?)
	local v = {
		sduiContext.dependencies.eventIngest,
		analyticsContext,
		universeId,
		placeId,
		rootPlaceId,
		appliedFilters,
		launchData,
		sduiContext.dependencies.sessionService,
		sduiContext
	}
	return React.useCallback(function(actionType: string?)
		if FFlagSduiResetHoverOnExperienceLaunch then
			HoverTileCoordinator.default:reset()
		end

		sduiReportGamePlayIntent({
			sduiContext = sduiContext,
			analyticsContext = analyticsContext,
			universeId = universeId,
			placeId = placeId,
			rootPlaceId = rootPlaceId,
			appliedFilters = appliedFilters,
			launchData = launchData,
			actionType = actionType
		})
	end, v)
end

return useSduiReportExperienceLaunched
