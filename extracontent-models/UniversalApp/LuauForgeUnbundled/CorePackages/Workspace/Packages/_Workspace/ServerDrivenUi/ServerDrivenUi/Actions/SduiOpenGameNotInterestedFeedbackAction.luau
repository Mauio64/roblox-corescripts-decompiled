local GameTile = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/GameTile")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")

local sduiActionType = SduiCoreSystem.SduiActionType
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getGameTileHiddenStore = GameTile.getGameTileHiddenStore

local fFlagLuaAppNotInterestedTileFeedbackButton = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagLuaAppNotInterestedTileFeedbackButton

local function reportInvalidParam(p2, p3, p4)
	p2.dependencies.logger.reportError(
		sduiErrorType.InvalidActionParams,
		{
			name = sduiActionType.OpenGameNotInterestedFeedback,
			message = p3,
			propName = p4
		},
		p2.appPage
	)
end

local function SduiOpenGameNotInterestedFeedbackAction(p2, p3, p4)
	local actionParams = if p2 then p2.actionParams else nil

	if actionParams == nil then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.OpenGameNotInterestedFeedback,
				message = "Missing actionParams",
				propName = nil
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
				name = sduiActionType.OpenGameNotInterestedFeedback,
				message = "Missing or invalid actionParam: universeId",
				propName = "universeId"
			},
			p4.appPage
		)

		return
	end

	local collectionId = actionParams.collectionId

	if typeof(collectionId) ~= "string" or collectionId == "" then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.OpenGameNotInterestedFeedback,
				message = "Missing or invalid actionParam: collectionId",
				propName = "collectionId"
			},
			p4.appPage
		)
	elseif fFlagLuaAppNotInterestedTileFeedbackButton then
		local gameTileHiddenStore = getGameTileHiddenStore(collectionId)
		local v5 = gameTileHiddenStore.getHiddenGames(false)[universeId] == true
		local v6 = gameTileHiddenStore.getFeedbackOpeners(false)[universeId]

		if v5 and v6 then
			v6()
		end
	end
end

return SduiOpenGameNotInterestedFeedbackAction
