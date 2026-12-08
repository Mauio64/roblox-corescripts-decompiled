local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

local CentralOverlay = require(parent.CentralOverlay)
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local DataHydration = require(parent.DataHydration)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local localizeStrings = Localization.localizeStrings
local RobloxAppEnums = require(parent.RobloxAppEnums)
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local Signals = require(parent.Signals)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

local FFlagGameItemDetailsHideErrorSnackbarIcon = require(ExperienceStoreServerDrivenUi.Flags.FFlagGameItemDetailsHideErrorSnackbarIcon)

local v = {}

local function showSnackbarIfRevokeFails(p: string, data)
	local v2 = DataHydration.Game.getGamePassStore(false).revokeOwnership(p)

	local v3 = {}
	local flag = false
	local function stopWatching() -- 1 equivalent call inferred from this helper
		flag = true
		local v4 = v[v3]
		v[v3] = nil

		if v4 then
			v4()
		end
	end

	local effect = Signals.createEffect(function(p2)
		local v4 = v2(p2)

		if v4 == nil then
			return
		end

		stopWatching() -- inferred equivalent call
		local configKey = data.configKey

		if v4.type == "error" and configKey then
			local success, result = pcall(function()
				local show = getSduiPageEntrySnackbarStore().show
				local v5 = {
					title = data.dependencies.localization:Format("Feature.Item.Message.ItemNotDeleted"),
					icon = 0
				}
				local icon

				if not FFlagGameItemDetailsHideErrorSnackbarIcon then
					icon = Foundation.Enums.IconName.X
				end

				v5.icon = icon
				show(configKey, v5)
			end)

			if not success then
				data.dependencies.logger.reportError(
					SduiErrorType.FailedToExecuteAction,
					{
						name = SduiActionType.RemoveGamePassFromInventory,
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
		v[v3] = effect
	end
end

local function SduiRemoveGamePassFromInventoryAction(p, _, p2)
	local actionParams = p and p.actionParams

	if actionParams == nil then
		p2.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = SduiActionType.RemoveGamePassFromInventory, message = "Missing actionParams" },
			p2.appPage
		)
		return
	end

	local gamePassId = actionParams.gamePassId

	if gamePassId == nil then
		p2.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = SduiActionType.RemoveGamePassFromInventory, message = "Missing gamePassId" },
			p2.appPage
		)
		return
	end

	local v2 = localizeStrings(p2.dependencies.localization, {
		title = "Feature.Item.Label.DeleteThisItem",
		body = "Feature.Item.Label.DeleteFromInventoryPermanently",
		confirmButtonText = "Feature.Catalog.Action.Delete"
	})

	local dispatch = p2.dependencies.dispatch
	dispatch(SetCentralOverlay(CentralOverlayType.ConfirmationDialog, {
		title = v2.title,
		body = v2.body,
		confirmButtonText = v2.confirmButtonText,
		confirmButtonVariant = Foundation.Enums.ButtonVariant.Alert,
		disablePortal = false,
		showCloseButton = true,
		onConfirm = function()
			showSnackbarIfRevokeFails(tostring(gamePassId), p2)
			dispatch(CloseCentralOverlay())
		end,
		onCancel = function()
			dispatch(CloseCentralOverlay())
		end
	}))
end

return SduiRemoveGamePassFromInventoryAction
