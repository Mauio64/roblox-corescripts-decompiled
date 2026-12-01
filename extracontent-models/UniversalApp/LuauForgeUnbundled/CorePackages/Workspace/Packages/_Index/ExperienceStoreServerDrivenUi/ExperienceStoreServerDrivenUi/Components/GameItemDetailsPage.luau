local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Foundation")
require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Navigation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/React")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiSharedUtilities")
local compositionTags = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/AppComposition").CompositionTags
local fFlagSduiPageEntryUseSharedHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SharedFlags").FFlagSduiPageEntryUseSharedHooks
local fFlagSduiToggleGamePassVote = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SharedFlags").FFlagSduiToggleGamePassVote

local sduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore
local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local sduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint

local fetchGameItemDetailsPageIfNeeded = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Api/fetchGameItemDetailsPageIfNeeded")
local getGameItemDetailsPageKey = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/getGameItemDetailsPageKey")
local refreshStoreForGameItem = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/refreshStoreForGameItem")
require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/GameItemType")

local function getFromPropsOrNavigationParams(p2, p3)
	return p2[p3] or p2.navigation and p2.navigation.getParam(p3)
end

local function GameItemDetailsPage(props)
	local itemType = props.itemType or props.navigation and props.navigation.getParam("itemType")
	local itemId = props.itemId or props.navigation and props.navigation.getParam("itemId")
	local universeId = props.universeId or props.navigation and props.navigation.getParam("universeId")

	local v5 = not (itemType and itemId) and "" or getGameItemDetailsPageKey(itemType, itemId)
	local pageTimer = props.pageTimer or props.navigation and props.navigation.getParam("pageTimer")

	local v6 = React.useMemo(function()
		return pageTimer or sduiLoadTimer.createLoadTimer("GameItemDetails")
	end, { v5, pageTimer })

	if fFlagSduiToggleGamePassVote then
		React.useLayoutEffect(function()
			if v5 ~= "" then
				getSduiPageEntrySnackbarStore().hide(v5)
			end
		end, { v5 })
	end

	React.useEffect(function()
		if itemType and itemId and universeId then
			fetchGameItemDetailsPageIfNeeded({ itemType = itemType, itemId = itemId, universeId = universeId }, v6)
		end
	end, { itemType, itemId, universeId, v6 })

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

	local v7 = React.useCallback(function()
		if itemType and itemId and universeId then
			local loadTimer = sduiLoadTimer.createLoadTimer("GameItemDetails")
			loadTimer.start("refresh")
			fetchGameItemDetailsPageIfNeeded({ itemType = itemType, itemId = itemId, universeId = universeId }, loadTimer, true):finally(function()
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
			tag = `col align-x-center size-full bg-surface-0 {compositionTags.Layout.Detail}`
		},
		{
			Page = React.createElement(Foundation.View, {
				tag = "fill size-full-0",
				LayoutOrder = 1
			}, {
				EntryPoint = React.createElement(sduiPageEntryPoint, {
					appPage = "GameItemDetails",
					configKey = v5,
					identifier = fFlagSduiPageEntryUseSharedHooks and "game_item_details_feed" or `{v5}_game_item_details_feed`,
					pageTimer = v6,
					includeNavigationHeaderBar = true,
					navButtonType = "close",
					refresh = v7,
					snackbarPortalLayoutOrder = 2147483647,
					contentTag = compositionTags.ContentRegion.Body,
					layoutTag = compositionTags.Layout.Detail
				})
			}),
			ActionBar = React.createElement(
				Foundation.View,
				{
					tag = `size-full-0 auto-y {compositionTags.ContentRegion.Body}`,
					LayoutOrder = 2
				},
				{
					EntryPoint = React.createElement(sduiFeatureEntryPoint, {
						appPage = "GameItemDetails",
						configKey = v5,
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
