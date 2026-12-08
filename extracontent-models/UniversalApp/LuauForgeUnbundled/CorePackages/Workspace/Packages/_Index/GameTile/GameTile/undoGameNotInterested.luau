local Loggers = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Loggers")
local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/LoggingProtocol")
local RobloxAppToastsRodux = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/RobloxAppToastsRodux")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/SharedFlags")
local UserSignals = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/UserSignals")

local default = LoggingProtocol.default
local postSendUserSignal = UserSignals.PostSendUserSignal
local setNetworkingErrorToast = RobloxAppToastsRodux.Thunks.SetNetworkingErrorToast
local userSignalTypes = UserSignals.UserSignalTypes
local mutedError = Loggers.mutedError

local getGameTileHiddenStore = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/HiddenGameTile/getGameTileHiddenStore")
local NotInterestedUserSignalTelemetryEventConfigs = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/NotInterestedUserSignalTelemetryEventConfigs")

local fFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton

local function undoGameNotInterested(data): boolean
	if data.appPage then
		data.setGameHidden(data.universeId, false)
		local v5

		if fFlagLuaAppNotInterestedTileFeedbackButton then
			local v6 = getGameTileHiddenStore(data.collectionId or "")
			v5 = v6.getFeedbackOpeners(false)[data.universeId]
			v6.setGameFeedbackOpener(data.universeId, nil)
		else
			v5 = nil
		end

		if data.onOptimisticUnhide then
			data.onOptimisticUnhide()
		end

		local success, result = pcall(function()
			local networking = data.networking

			local v8 = { id = data.universeId, assetType = 0, signalOrigin = 0 }
			local v9 = if data.isSponsored then userSignalTypes.AssetType.SponsoredGame else userSignalTypes.AssetType.Game
			v8.assetType = v9

			v8.signalOrigin = {
				productSurface = data.appPage,
				topicId = data.collectionId or "",
				subIds = { data.collectionId or "" }
			}
			postSendUserSignal(
				networking,
				{ boolValue = false },
				v8,
				userSignalTypes.SignalValueType.Bool,
				userSignalTypes.SignalType.NotInterested
			):catch(function(p2)
				data.setGameHidden(data.universeId, true)

				if fFlagLuaAppNotInterestedTileFeedbackButton and v5 then
					local v10 = getGameTileHiddenStore(data.collectionId or "")

					if v10.getFeedbackOpeners(false)[data.universeId] == nil then
						v10.setGameFeedbackOpener(data.universeId, v5)
					end
				end

				data.dispatch(setNetworkingErrorToast(p2))
				default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedUserSignalFailed, 1)
			end)
		end)

		if success then
			return true
		end

		data.setGameHidden(data.universeId, true)

		if fFlagLuaAppNotInterestedTileFeedbackButton and v5 then
			getGameTileHiddenStore(data.collectionId or "").setGameFeedbackOpener(data.universeId, v5)
		end

		mutedError(result)

		return true
	end

	default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedMissingAppPage, 1)

	data.dispatch(setNetworkingErrorToast())
	return false
end

return undoGameNotInterested
