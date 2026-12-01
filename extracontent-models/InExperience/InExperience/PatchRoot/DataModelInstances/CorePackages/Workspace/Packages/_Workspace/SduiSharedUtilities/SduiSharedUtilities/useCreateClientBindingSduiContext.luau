local parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(parent.React)
local Signals = require(parent.Signals)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiErrors = SduiCoreSystem.SduiErrors
local CollectionViews = require(parent.CollectionViews)
local useCollectionLayoutConfig = CollectionViews.useCollectionLayoutConfig
local getSduiServiceDependenciesStore = SduiCoreSystem.getSduiServiceDependenciesStore

local CollectionViews2 = require(parent.CollectionViews)
local CollectionItemSize = CollectionViews2.CollectionViewTypes.CollectionItemSize

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppCompositionAlways = SharedFlags.FFlagLuaAppCompositionAlways

local v = {
	numColumns = 3,
	fractionalItemAmount = 0,
	columnGap = 24,
	sideMargin = 24,
	verticalPadding = 16
}

local function useCreateClientBindingSduiContext(appPage: string, p, p2: number?, dataUpdatedTimestamp: number?, configKey: string?, flag: boolean?, p3: string?, scrollAway, videoPlaybackContext)
	local routeName = p3 or appPage
	local v2 = nil
	local getPageLayoutConfig

	if FFlagLuaAppCompositionAlways then
		getPageLayoutConfig = nil
	else
		v2 = useCollectionLayoutConfig(p, p2)
		getPageLayoutConfig = React.useCallback(function(p4)
			return Signals.createComputed(function(p5)
				if flag ~= false then
					return v
				end

				if v2 then
					return (v2[p4] or v2[CollectionItemSize.Small])(p5)
				end

				SduiLogger.reportError(
					SduiErrors.SduiErrorType.NoPageLayoutConfig,
					{
						message = `No page layout config available for {appPage}, returning default config`
					},
					appPage
				)

				return v
			end)
		end, { v2, appPage, flag })
	end

	return (React.useMemo(function()
		return {
			dependencies = getSduiServiceDependenciesStore().getDependencies(appPage),
			appPage = appPage,
			routeName = routeName,
			getPageLayoutConfig = getPageLayoutConfig,
			appCompositionEnabled = flag == nil or flag,
			dataUpdatedTimestamp = dataUpdatedTimestamp,
			configKey = configKey,
			scrollAway = scrollAway,
			videoPlaybackContext = videoPlaybackContext
		}
	end, {
		appPage,
		routeName,
		getPageLayoutConfig,
		dataUpdatedTimestamp,
		configKey,
		flag,
		scrollAway,
		videoPlaybackContext
	}))
end

return useCreateClientBindingSduiContext
