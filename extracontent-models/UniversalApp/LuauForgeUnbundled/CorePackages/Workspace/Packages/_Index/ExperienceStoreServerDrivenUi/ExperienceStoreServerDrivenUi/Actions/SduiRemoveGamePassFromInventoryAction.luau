local CentralOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/CentralOverlay")
local closeCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local setCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/DataHydration")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Foundation")
local localizeStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Localization").localizeStrings
local centralOverlayType = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/RobloxAppEnums").CentralOverlayType
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Signals")
local getSduiPageEntrySnackbarStore = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiSharedUtilities").getSduiPageEntrySnackbarStore

local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiCoreSystem")
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local sduiActionType = SduiCoreSystem.SduiActionType

local FFlagGameItemDetailsHideErrorSnackbarIcon = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Flags/FFlagGameItemDetailsHideErrorSnackbarIcon")

local v5 = {}

local function showSnackbarIfRevokeFails(p2, data)
	local v6 = DataHydration.Game.getGamePassStore(false).revokeOwnership(p2)

	local v7 = {}
	local flag = false
	local function stopWatching()
		flag = true
		local v8 = v5[v7]
		v5[v7] = nil

		if v8 then
			v8()
		end
	end

	local effect = Signals.createEffect(function(p3)
		local v8 = v6(p3)

		if v8 == nil then
			return
		end

		flag = true
		local v9 = v5[v7]
		v5[v7] = nil

		if v9 then
			v9()
		end

		local configKey = data.configKey

		if v8.type == "error" and configKey then
			local success, result = pcall(function()
				local show = getSduiPageEntrySnackbarStore().show
				local v11 = {
					title = data.dependencies.localization:Format("Feature.Item.Message.ItemNotDeleted"),
					icon = 0
				}
				local v12 = if not FFlagGameItemDetailsHideErrorSnackbarIcon then Foundation.Enums.IconName.X else nil
				v11.icon = v12
				show(configKey, v11)
			end)

			if not success then
				data.dependencies.logger.reportError(
					sduiErrorType.FailedToExecuteAction,
					{
						name = sduiActionType.RemoveGamePassFromInventory,
						message = tostring(result)
					},
					data.appPage
				)
			end
		end
	end)

	if flag then
		effect()
	else
		v5[v7] = effect
	end
end

local function SduiRemoveGamePassFromInventoryAction(p2, p3, p4)
	local actionParams = p2 and p2.actionParams

	if actionParams == nil then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.RemoveGamePassFromInventory,
				message = "Missing actionParams"
			},
			p4.appPage
		)
		return
	end

	local gamePassId = actionParams.gamePassId

	if gamePassId == nil then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.RemoveGamePassFromInventory,
				message = "Missing gamePassId"
			},
			p4.appPage
		)
		return
	end

	local v6 = localizeStrings(p4.dependencies.localization, {
		title = "Feature.Item.Label.DeleteThisItem",
		body = "Feature.Item.Label.DeleteFromInventoryPermanently",
		confirmButtonText = "Feature.Catalog.Action.Delete"
	})

	local dispatch = p4.dependencies.dispatch
	dispatch(setCentralOverlay(centralOverlayType.ConfirmationDialog, {
		title = v6.title,
		body = v6.body,
		confirmButtonText = v6.confirmButtonText,
		confirmButtonVariant = Foundation.Enums.ButtonVariant.Alert,
		disablePortal = false,
		showCloseButton = true,
		onConfirm = function()
			showSnackbarIfRevokeFails(tostring(gamePassId), p4)
			dispatch(closeCentralOverlay())
		end,
		onCancel = function()
			dispatch(closeCentralOverlay())
		end
	}))
end

return SduiRemoveGamePassFromInventoryAction
