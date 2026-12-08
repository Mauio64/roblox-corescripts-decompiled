local parent = script:FindFirstAncestor("GameTile").Parent
local Signals = require(parent.Signals)

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton

local function createGameTileHiddenStore()
	local signal, v = Signals.createSignal({})
	local v2, v3

	if FFlagLuaAppNotInterestedTileFeedbackButton then
		v2, v3 = Signals.createSignal({})
	else
		v2 = nil
		v3 = nil
	end

	local gameTileHiddenStore = {
		setGameHidden = function(p: string, flag: boolean)
			local clone = table.clone(signal(false))
			clone[p] = flag
			v(clone)
		end,
		getHiddenGames = signal,
		setGameFeedbackOpener = FFlagLuaAppNotInterestedTileFeedbackButton and function(p: string, callback)
			local clone = table.clone(v2(false))

			if callback then
				clone[p] = callback
			else
				clone[p] = nil
			end

			v3(clone)
		end or nil,
		getFeedbackOpeners = 0
	}
	local getFeedbackOpeners

	if FFlagLuaAppNotInterestedTileFeedbackButton then
		getFeedbackOpeners = v2
	end

	gameTileHiddenStore.getFeedbackOpeners = getFeedbackOpeners
	return gameTileHiddenStore
end

return createGameTileHiddenStore
