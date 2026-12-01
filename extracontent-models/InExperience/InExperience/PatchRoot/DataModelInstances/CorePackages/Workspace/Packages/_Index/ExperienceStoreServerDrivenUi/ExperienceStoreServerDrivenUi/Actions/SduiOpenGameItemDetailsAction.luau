local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

local isGameItemType = require(ExperienceStoreServerDrivenUi.Utils.isGameItemType)
local navigateToGameItemDetails = require(ExperienceStoreServerDrivenUi.Navigation.navigateToGameItemDetails)
local navigateToLegacyGameItemPage = require(ExperienceStoreServerDrivenUi.Navigation.navigateToLegacyGameItemPage)

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGameItemDetailsSdui = SharedFlags.FFlagEnableGameItemDetailsSdui
local FStringGameItemDetailsIxpLayer = require(ExperienceStoreServerDrivenUi.Flags.FStringGameItemDetailsIxpLayer)

local function reportInvalidParam(p, propName: string, p2)
	p.dependencies.logger.reportError(
		SduiErrorType.InvalidActionParams,
		{
			name = SduiActionType.OpenGameItemDetails,
			message = `Invalid or missing {propName}: {tostring(p2)}`,
			propName = propName
		},
		p.appPage
	)
end

local function SduiOpenGameItemDetailsAction(p, p2, p3)
	local actionParams = p and p.actionParams

	if actionParams == nil then
		p3.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = SduiActionType.OpenGameItemDetails, message = "Missing actionParams" },
			p3.appPage
		)
		return
	end

	local itemId = actionParams.itemId

	if typeof(itemId) ~= "string" or itemId == "" then
		p3.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{
				name = SduiActionType.OpenGameItemDetails,
				message = `Invalid or missing itemId: {tostring(itemId)}`,
				propName = "itemId"
			},
			p3.appPage
		)

		return
	end

	local itemType = actionParams.itemType

	if not isGameItemType(itemType) then
		p3.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{
				name = SduiActionType.OpenGameItemDetails,
				message = `Invalid or missing itemType: {tostring(itemType)}`,
				propName = "itemType"
			},
			p3.appPage
		)

		return
	end

	local universeId = actionParams.universeId

	if typeof(universeId) ~= "string" or universeId == "" then
		p3.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{
				name = SduiActionType.OpenGameItemDetails,
				message = `Invalid or missing universeId: {tostring(universeId)}`,
				propName = "universeId"
			},
			p3.appPage
		)

		return
	end

	if FStringGameItemDetailsIxpLayer ~= "" then
		local IxpServiceWrapper = require(parent.IxpServiceWrapper)
		IxpServiceWrapper.IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringGameItemDetailsIxpLayer)
	end

	local v = { itemType = itemType, itemId = itemId, universeId = universeId }

	if FFlagEnableGameItemDetailsSdui then
		navigateToGameItemDetails(p3.dependencies.getNavigation(), v)
		return
	end

	local v2 = navigateToLegacyGameItemPage(p3, p2, v)

	if v2 ~= nil then
		p3.dependencies.logger.reportError(
			SduiErrorType.FailedToExecuteAction,
			{
				name = SduiActionType.OpenGameItemDetails,
				message = `Couldn't open the legacy page for item {itemId}: {v2}`
			},
			p3.appPage
		)
	end
end

return SduiOpenGameItemDetailsAction
