local parent = script:FindFirstAncestor("ServerDrivenUi").Parent

local GameTile = require(parent.GameTile)
local SduiCoreSystem = require(parent.SduiCoreSystem)

local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getGameTileHiddenStore = GameTile.getGameTileHiddenStore

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton

local function reportInvalidParam(p, message: string, propName: string?) -- 3 equivalent calls inferred from this helper
	p.dependencies.logger.reportError(
		SduiErrorType.InvalidActionParams,
		{
			name = SduiActionType.OpenGameNotInterestedFeedback,
			message = message,
			propName = propName
		},
		p.appPage
	)
end

local function SduiOpenGameNotInterestedFeedbackAction(p, _, p2)
	local actionParams

	if p then
		actionParams = p.actionParams
	end

	if actionParams == nil then
		reportInvalidParam(p2, "Missing actionParams") -- inferred equivalent call
		return
	end

	local universeId = actionParams.universeId

	if typeof(universeId) ~= "string" or universeId == "" then
		reportInvalidParam(p2, "Missing or invalid actionParam: universeId", "universeId") -- inferred equivalent call
		return
	end

	local collectionId = actionParams.collectionId

	if typeof(collectionId) ~= "string" or collectionId == "" then
		reportInvalidParam(p2, "Missing or invalid actionParam: collectionId", "collectionId") -- inferred equivalent call
	elseif FFlagLuaAppNotInterestedTileFeedbackButton then
		local gameTileHiddenStore = getGameTileHiddenStore(collectionId)
		local v = gameTileHiddenStore.getHiddenGames(false)[universeId] == true
		local v2 = gameTileHiddenStore.getFeedbackOpeners(false)[universeId]

		if v and v2 then
			v2()
		end
	end
end

return SduiOpenGameNotInterestedFeedbackAction
