local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

local Foundation = require(parent.Foundation)
require(parent.Navigation)
local React = require(parent.React)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local AppComposition = require(parent.AppComposition)
local CompositionTags = AppComposition.CompositionTags
local SharedFlags = require(parent.SharedFlags)
local FFlagSduiPageEntryUseSharedHooks = SharedFlags.FFlagSduiPageEntryUseSharedHooks
local SharedFlags2 = require(parent.SharedFlags)
local FFlagSduiToggleGamePassVote = SharedFlags2.FFlagSduiToggleGamePassVote

local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint

local fetchGameItemDetailsPageIfNeeded = require(ExperienceStoreServerDrivenUi.Api.fetchGameItemDetailsPageIfNeeded)
local getGameItemDetailsPageKey = require(ExperienceStoreServerDrivenUi.Utils.getGameItemDetailsPageKey)
local refreshStoreForGameItem = require(ExperienceStoreServerDrivenUi.Utils.refreshStoreForGameItem)
require(ExperienceStoreServerDrivenUi.Utils.GameItemType)

local function getFromPropsOrNavigationParams(p, p2: string) -- 4 equivalent calls inferred from this helper
	return p[p2] or p.navigation and p.navigation.getParam(p2)
end

local function GameItemDetailsPage(p)
	local itemType = getFromPropsOrNavigationParams(p, "itemType") -- inferred equivalent call
	local itemId = getFromPropsOrNavigationParams(p, "itemId") -- inferred equivalent call
	local universeId = getFromPropsOrNavigationParams(p, "universeId") -- inferred equivalent call
	local configKey = not (itemType and itemId) and "" or getGameItemDetailsPageKey(itemType, itemId)
	local v = getFromPropsOrNavigationParams(p, "pageTimer") -- inferred equivalent call
	local pageTimer = React.useMemo(function()
		return v or SduiLoadTimer.createLoadTimer("GameItemDetails")
	end, { configKey, v })

	if FFlagSduiToggleGamePassVote then
		React.useLayoutEffect(function()
			if configKey ~= "" then
				getSduiPageEntrySnackbarStore().hide(configKey)
			end
		end, { configKey })
	end

	React.useEffect(function()
		if itemType and itemId and universeId then
			fetchGameItemDetailsPageIfNeeded(
				{ itemType = itemType, itemId = itemId, universeId = universeId },
				pageTimer
			)
		end
	end, { itemType, itemId, universeId, pageTimer })

	React.useEffect(function()
		return function()
			if itemType and itemId and universeId then
				refreshStoreForGameItem({
					itemType = itemType,
					itemId = itemId,
					universeId = universeId
				})
			end
		end
	end, { itemType, itemId, universeId })

	local refresh = React.useCallback(function()
		if itemType and itemId and universeId then
			local loadTimer = SduiLoadTimer.createLoadTimer("GameItemDetails")
			loadTimer.start("refresh")
			fetchGameItemDetailsPageIfNeeded(
				{ itemType = itemType, itemId = itemId, universeId = universeId },
				loadTimer,
				true
			):finally(function()
				loadTimer.logRefreshComplete()
			end)
		end
	end, { itemType, itemId, universeId })

	if itemType == nil or itemId == nil or universeId == nil then
		return nil
	end

	return React.createElement(
		Foundation.View,
		{
			tag = `col align-x-center size-full bg-surface-0 {CompositionTags.Layout.Detail}`
		},
		{
			Page = React.createElement(Foundation.View, {
				tag = "fill size-full-0",
				LayoutOrder = 1
			}, {
				EntryPoint = React.createElement(SduiPageEntryPoint, {
					appPage = "GameItemDetails",
					configKey = configKey,
					identifier = FFlagSduiPageEntryUseSharedHooks and "game_item_details_feed" or `{configKey}_game_item_details_feed`,
					pageTimer = pageTimer,
					includeNavigationHeaderBar = true,
					navButtonType = "close",
					refresh = refresh,
					snackbarPortalLayoutOrder = 2147483647,
					contentTag = CompositionTags.ContentRegion.Body,
					layoutTag = CompositionTags.Layout.Detail
				})
			}),
			ActionBar = React.createElement(
				Foundation.View,
				{
					tag = `size-full-0 auto-y {CompositionTags.ContentRegion.Body}`,
					LayoutOrder = 2
				},
				{
					EntryPoint = React.createElement(SduiFeatureEntryPoint, {
						appPage = "GameItemDetails",
						configKey = configKey,
						identifier = "game_item_details_action_bar",
						shouldDisplayError = false,
						shouldDisplayLoading = false
					})
				}
			)
		}
	)
end

return React.memo(GameItemDetailsPage)
