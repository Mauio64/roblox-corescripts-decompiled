local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiCoreSystem")
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local sduiActionType = SduiCoreSystem.SduiActionType

local isGameItemType = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Utils/isGameItemType")
local navigateToGameItemDetails = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Navigation/navigateToGameItemDetails")
local navigateToLegacyGameItemPage = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Navigation/navigateToLegacyGameItemPage")

local fFlagEnableGameItemDetailsSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SharedFlags").FFlagEnableGameItemDetailsSdui
local FStringGameItemDetailsIxpLayer = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Flags/FStringGameItemDetailsIxpLayer")

local function reportInvalidParam(p2, p3, p4)
	p2.dependencies.logger.reportError(
		sduiErrorType.InvalidActionParams,
		{
			name = sduiActionType.OpenGameItemDetails,
			message = `Invalid or missing {p3}: {tostring(p4)}`,
			propName = p3
		},
		p2.appPage
	)
end

local function SduiOpenGameItemDetailsAction(p2, p3, p4)
	local actionParams = p2 and p2.actionParams

	if actionParams == nil then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.OpenGameItemDetails,
				message = "Missing actionParams"
			},
			p4.appPage
		)
		return
	end

	local itemId = actionParams.itemId

	if typeof(itemId) ~= "string" or itemId == "" then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.OpenGameItemDetails,
				message = `Invalid or missing itemId: {tostring(itemId)}`,
				propName = "itemId"
			},
			p4.appPage
		)

		return
	end

	local itemType = actionParams.itemType

	if not isGameItemType(itemType) then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.OpenGameItemDetails,
				message = `Invalid or missing itemType: {tostring(itemType)}`,
				propName = "itemType"
			},
			p4.appPage
		)

		return
	end

	local universeId = actionParams.universeId

	if typeof(universeId) ~= "string" or universeId == "" then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.OpenGameItemDetails,
				message = `Invalid or missing universeId: {tostring(universeId)}`,
				propName = "universeId"
			},
			p4.appPage
		)

		return
	end

	if FStringGameItemDetailsIxpLayer ~= "" then
		require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/IxpServiceWrapper").IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringGameItemDetailsIxpLayer)
	end

	local v5 = { itemType = itemType, itemId = itemId, universeId = universeId }

	if fFlagEnableGameItemDetailsSdui then
		navigateToGameItemDetails(p4.dependencies.getNavigation(), v5)
		return
	end

	local v6 = navigateToLegacyGameItemPage(p4, p3, v5)

	if v6 ~= nil then
		p4.dependencies.logger.reportError(
			sduiErrorType.FailedToExecuteAction,
			{
				name = sduiActionType.OpenGameItemDetails,
				message = `Couldn't open the legacy page for item {itemId}: {v6}`
			},
			p4.appPage
		)
	end
end

return SduiOpenGameItemDetailsAction
