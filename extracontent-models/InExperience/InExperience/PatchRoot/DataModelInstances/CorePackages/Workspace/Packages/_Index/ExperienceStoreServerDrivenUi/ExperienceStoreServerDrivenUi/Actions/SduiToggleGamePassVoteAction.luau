local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

local DataHydration = require(parent.DataHydration)
local Foundation = require(parent.Foundation)
local Signals = require(parent.Signals)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local getSduiPageEntrySnackbarStore = SduiSharedUtilities.getSduiPageEntrySnackbarStore

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

local FFlagGameItemDetailsHideErrorSnackbarIcon = require(ExperienceStoreServerDrivenUi.Flags.FFlagGameItemDetailsHideErrorSnackbarIcon)

local FFlagGameItemDetailsBuyGamePassVoteMessage = require(ExperienceStoreServerDrivenUi.Flags.FFlagGameItemDetailsBuyGamePassVoteMessage)

local v = { FloodCheckThresholdMet = "Feature.Toast.VoteError.FloodCheckThresholdMet" }

if FFlagGameItemDetailsBuyGamePassVoteMessage then
	v.BuyGamePass = "Feature.VotingPanel.Label.BuyGamePassMessage"
end

local function showVoteErrorSnackbar(data, reasonForNotVoteable: string?)
	local configKey = data.configKey

	if configKey == nil then
		return
	end

	local v2 = reasonForNotVoteable and v[reasonForNotVoteable] or "Feature.Toast.VoteError.NotSaved"

	local success, result = pcall(function()
		local show = getSduiPageEntrySnackbarStore().show
		local v3 = {
			title = data.dependencies.localization:Format(v2),
			icon = 0
		}
		local icon

		if not FFlagGameItemDetailsHideErrorSnackbarIcon then
			icon = Foundation.Enums.IconName.X
		end

		v3.icon = icon
		show(configKey, v3)
	end)

	if not success then
		data.dependencies.logger.reportError(
			SduiErrorType.FailedToExecuteAction,
			{ name = SduiActionType.ToggleGamePassVote, message = tostring(result) },
			data.appPage
		)
	end
end

local v2 = {}

local function SduiToggleGamePassVoteAction(p, _, p2)
	local actionParams = p and p.actionParams

	if actionParams == nil then
		p2.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{ name = SduiActionType.ToggleGamePassVote, message = "Missing actionParams" },
			p2.appPage
		)
		return
	end

	local gamePassId = actionParams.gamePassId
	local voteDirection = actionParams.voteDirection

	if gamePassId == nil or typeof(voteDirection) ~= "boolean" then
		p2.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{
				name = SduiActionType.ToggleGamePassVote,
				message = "Missing gamePassId or voteDirection"
			},
			p2.appPage
		)
		return
	end

	local v3 = tostring(gamePassId)

	local gamePassVoteStore = DataHydration.Game.getGamePassVoteStore(false)
	local data = gamePassVoteStore.getGamePassVote(v3).data(false)
	local v4

	if data then
		v4 = data.userVote
	end

	if v4 == voteDirection then
		voteDirection = nil
	end

	local v5 = actionParams.isOwned == false
	local v6 = gamePassVoteStore.updateUserVote(v3, voteDirection, v5)

	local v7 = {}
	local flag = false
	local function stopWatching() -- 1 equivalent call inferred from this helper
		flag = true
		local v8 = v2[v7]
		v2[v7] = nil

		if v8 then
			v8()
		end
	end

	local effect = Signals.createEffect(function(p3)
		local v8 = v6(p3)

		if v8 == nil then
			return
		end

		stopWatching() -- inferred equivalent call

		if v8.type == "error" then
			showVoteErrorSnackbar(p2, v8.reasonForNotVoteable)
		end
	end)

	if flag then
		effect()
	else
		v2[v7] = effect
	end
end

return SduiToggleGamePassVoteAction
