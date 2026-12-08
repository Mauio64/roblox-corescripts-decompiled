local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/DataHydration")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Foundation")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Signals")
local getSduiPageEntrySnackbarStore = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiSharedUtilities").getSduiPageEntrySnackbarStore

local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiCoreSystem")
local sduiActionType = SduiCoreSystem.SduiActionType
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

local FFlagGameItemDetailsHideErrorSnackbarIcon = require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Flags/FFlagGameItemDetailsHideErrorSnackbarIcon")

local v5 = { FloodCheckThresholdMet = "Feature.Toast.VoteError.FloodCheckThresholdMet" }

if require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Flags/FFlagGameItemDetailsBuyGamePassVoteMessage") then
	v5.BuyGamePass = "Feature.VotingPanel.Label.BuyGamePassMessage"
end

local function showVoteErrorSnackbar(data, reasonForNotVoteable)
	local configKey = data.configKey

	if configKey == nil then
		return
	end

	local v6 = reasonForNotVoteable and v5[reasonForNotVoteable] or "Feature.Toast.VoteError.NotSaved"

	local success, result = pcall(function()
		local show = getSduiPageEntrySnackbarStore().show
		local v8 = {
			title = data.dependencies.localization:Format(v6),
			icon = 0
		}
		local v9 = if not FFlagGameItemDetailsHideErrorSnackbarIcon then Foundation.Enums.IconName.X else nil
		v8.icon = v9
		show(configKey, v8)
	end)

	if not success then
		data.dependencies.logger.reportError(
			sduiErrorType.FailedToExecuteAction,
			{ name = sduiActionType.ToggleGamePassVote, message = tostring(result) },
			data.appPage
		)
	end
end

local v6 = {}

local function SduiToggleGamePassVoteAction(p2, p3, p4)
	local actionParams = p2 and p2.actionParams

	if actionParams == nil then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.ToggleGamePassVote,
				message = "Missing actionParams"
			},
			p4.appPage
		)
		return
	end

	local gamePassId = actionParams.gamePassId
	local voteDirection = actionParams.voteDirection

	if gamePassId == nil or typeof(voteDirection) ~= "boolean" then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.ToggleGamePassVote,
				message = "Missing gamePassId or voteDirection"
			},
			p4.appPage
		)
		return
	end

	local v7 = tostring(gamePassId)

	local gamePassVoteStore = DataHydration.Game.getGamePassVoteStore(false)
	local data = gamePassVoteStore.getGamePassVote(v7).data(false)
	local v8 = if data then data.userVote else nil

	if v8 == voteDirection then
		voteDirection = nil
	end

	local v9 = actionParams.isOwned == false
	local v10 = gamePassVoteStore.updateUserVote(v7, voteDirection, v9)

	local v11 = {}
	local flag = false
	local function stopWatching()
		flag = true
		local v12 = v6[v11]
		v6[v11] = nil

		if v12 then
			v12()
		end
	end

	local effect = Signals.createEffect(function(p5)
		local v12 = v10(p5)

		if v12 == nil then
			return
		end

		flag = true
		local v13 = v6[v11]
		v6[v11] = nil

		if v13 then
			v13()
		end

		if v12.type == "error" then
			showVoteErrorSnackbar(p4, v12.reasonForNotVoteable)
		end
	end)

	if flag then
		effect()
	else
		v6[v11] = effect
	end
end

return SduiToggleGamePassVoteAction
