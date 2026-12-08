local GameTile = script:FindFirstAncestor("GameTile")
local parent = GameTile.Parent

local Loggers = require(parent.Loggers)
local LoggingProtocol = require(parent.LoggingProtocol)
local RobloxAppToastsRodux = require(parent.RobloxAppToastsRodux)
local SharedFlags = require(parent.SharedFlags)
local UserSignals = require(parent.UserSignals)

local default = LoggingProtocol.default
local PostSendUserSignal = UserSignals.PostSendUserSignal
local SetNetworkingErrorToast = RobloxAppToastsRodux.Thunks.SetNetworkingErrorToast
local UserSignalTypes = UserSignals.UserSignalTypes
local mutedError = Loggers.mutedError

local getGameTileHiddenStore = require(GameTile.HiddenGameTile.getGameTileHiddenStore)
local NotInterestedUserSignalTelemetryEventConfigs = require(GameTile.NotInterestedUserSignalTelemetryEventConfigs)

local FFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton

local function undoGameNotInterested(data): boolean
	if data.appPage then
		data.setGameHidden(data.universeId, false)
		local v

		if FFlagLuaAppNotInterestedTileFeedbackButton then
			local gameTileHiddenStore = getGameTileHiddenStore(data.collectionId or "")
			v = gameTileHiddenStore.getFeedbackOpeners(false)[data.universeId]
			gameTileHiddenStore.setGameFeedbackOpener(data.universeId, nil)
		else
			v = nil
		end

		if data.onOptimisticUnhide then
			data.onOptimisticUnhide()
		end

		local success, result = pcall(function()
			local networking = data.networking

			local v2 = { id = data.universeId, assetType = 0, signalOrigin = 0 }
			local assetType

			if data.isSponsored then
				assetType = UserSignalTypes.AssetType.SponsoredGame
			else
				assetType = UserSignalTypes.AssetType.Game
			end

			v2.assetType = assetType

			v2.signalOrigin = {
				productSurface = data.appPage,
				topicId = data.collectionId or "",
				subIds = { data.collectionId or "" }
			}
			PostSendUserSignal(
				networking,
				{ boolValue = false },
				v2,
				UserSignalTypes.SignalValueType.Bool,
				UserSignalTypes.SignalType.NotInterested
			):catch(function(p)
				data.setGameHidden(data.universeId, true)

				if FFlagLuaAppNotInterestedTileFeedbackButton and v then
					local gameTileHiddenStore = getGameTileHiddenStore(data.collectionId or "")

					if gameTileHiddenStore.getFeedbackOpeners(false)[data.universeId] == nil then
						gameTileHiddenStore.setGameFeedbackOpener(data.universeId, v)
					end
				end

				data.dispatch(SetNetworkingErrorToast(p))
				default:logRobloxTelemetryCounter(
					NotInterestedUserSignalTelemetryEventConfigs.NotInterestedUserSignalFailed,
					1
				)
			end)
		end)

		if success then
			return true
		end

		data.setGameHidden(data.universeId, true)

		if FFlagLuaAppNotInterestedTileFeedbackButton and v then
			getGameTileHiddenStore(data.collectionId or "").setGameFeedbackOpener(data.universeId, v)
		end

		mutedError(result)

		return true
	end

	default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedMissingAppPage, 1)

	data.dispatch(SetNetworkingErrorToast())
	return false
end

return undoGameNotInterested
