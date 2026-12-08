local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Signals")

local fFlagLuaAppNotInterestedTileFeedbackButton = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/SharedFlags").FFlagLuaAppNotInterestedTileFeedbackButton

local function createGameTileHiddenStore()
	local signal, v5 = Signals.createSignal({})
	local v6, v7

	if fFlagLuaAppNotInterestedTileFeedbackButton then
		v6, v7 = Signals.createSignal({})
	else
		v6 = nil
		v7 = nil
	end

	return {
		setGameHidden = function(p2, p3)
			local clone = table.clone(signal(false))
			clone[p2] = p3
			v5(clone)
		end,
		getHiddenGames = signal,
		setGameFeedbackOpener = fFlagLuaAppNotInterestedTileFeedbackButton and function(p2, p3)
			local clone = table.clone(v6(false))

			if p3 then
				clone[p2] = p3
			else
				clone[p2] = nil
			end

			v7(clone)
		end or nil,
		getFeedbackOpeners = if fFlagLuaAppNotInterestedTileFeedbackButton then v6 else nil
	}
end

return createGameTileHiddenStore
