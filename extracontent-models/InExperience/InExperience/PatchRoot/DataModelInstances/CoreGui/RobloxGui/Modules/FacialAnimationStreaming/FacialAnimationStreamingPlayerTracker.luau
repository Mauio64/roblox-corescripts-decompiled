local engineFeature = game:GetEngineFeature("LoadStreamAnimationReplaceErrorsWithTelemetryFeature")
local Flags = script.Parent.Parent.Flags

local FFlagFacialAnimationStreamingClearTrackImprovementsV2 = require(Flags.FFlagFacialAnimationStreamingClearTrackImprovementsV2)

local FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving = require(Flags.FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving)

local FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator = require(Flags.FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator)
local FFlagStopStreamTrackOnDeath = require(Flags.FFlagStopStreamTrackOnDeath)

local FFlagFacialAnimationStreamingClearAllConnectionsFix2 = require(Flags.FFlagFacialAnimationStreamingClearAllConnectionsFix2)

local FFlagFacialAnimationStreamingClearCharacterConnections = require(Flags.FFlagFacialAnimationStreamingClearCharacterConnections)

local FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C = require(Flags.FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C)

local connections = {
	CharacterAdded = "CharacterAdded",
	CharacterRemoving = "CharacterRemoving",
	CharacterDescendantAdded = "CharacterDescendantAdded",
	CharacterDescendantRemoving = "CharacterDescendantRemoving",
	AnimatorDataModelReady = "AnimatorDataModelReady",
	PlayerEmoted = "PlayerEmoted",
	PlayerChatted = "PlayerChatted",
	EmoteFinished = "EmoteFinished",
	PlayerDied = "PlayerDied"
}

local v = {
	connections.CharacterDescendantAdded,
	connections.CharacterDescendantRemoving,
	connections.AnimatorDataModelReady,
	connections.PlayerEmoted,
	connections.EmoteFinished,
	connections.PlayerDied
}

local v2 = FFlagFacialAnimationStreamingClearAllConnectionsFix2
	or FFlagFacialAnimationStreamingClearCharacterConnections

return {
	["Connections"] = connections,
	new = function(data)
		local players = data.Players
		local faceAnimatorService = data.FaceAnimatorService
		local emoteHelper = data.EmoteHelper
		local voiceChatServiceManager = data.VoiceChatServiceManager
		local log = data.log
		local wait = data.wait or wait
		local createStreamAnimation = data.createStreamAnimation or function()
			return Instance.new("TrackerStreamAnimation")
		end

		local v3 = {}

		local v4 = {}
		local v5 = {}
		local v6 = {}
		local v7 = {}

		local v8 = {}

		local function playerTrace(p, p2) -- 19 equivalent calls inferred from this helper
			local v9 = ""
			local v10 = ""

			if p2 then
				if p2.UserId then
					v9 = tostring(p2.UserId)
				end

				if p2.Name then
					v10 = p2.Name
				end
			end

			log:trace(string.format("%s {id: %s, name: %s}.", p, v9, v10))
		end

		local function clearConnection(p, p2) -- 17 equivalent calls inferred from this helper
			if v5[p.UserId] and v5[p.UserId][p2] then
				v5[p.UserId][p2]:Disconnect()
				v5[p.UserId][p2] = nil
			end
		end

		local function clearAllConnections(p)
			if v2 then
				for _, v9 in pairs(connections) do
					clearConnection(p, v9) -- inferred equivalent call
				end
			else
				for _, v9 in ipairs(connections) do
					clearConnection(p, v9) -- inferred equivalent call
				end
			end

			v5[p.UserId] = {}
		end

		local function clearCharacterAnimations(p)
			playerTrace("clearCharacterAnimations", p) -- inferred equivalent call

			if v4[p.UserId] then
				if FFlagFacialAnimationStreamingClearTrackImprovementsV2 then
					if v4[p.UserId].animationTrack then
						v4[p.UserId].animationTrack:Stop(0)
						v4[p.UserId].animationTrack = nil
					end

					if v4[p.UserId].animation then
						v4[p.UserId].animation = nil
					end
				else
					if v4[p.UserId].animation then
						v4[p.UserId].animation:Destroy()
						v4[p.UserId].animation = nil
					end

					if v4[p.UserId].animationTrack then
						v4[p.UserId].animationTrack:Stop(0)
						v4[p.UserId].animationTrack:Destroy()
						v4[p.UserId].animationTrack = nil
					end
				end

				v4[p.UserId] = nil
			end
		end

		local function getPlayerFaceControls(player)
			if player and player.Character then
				return player.Character:FindFirstChildWhichIsA("FaceControls", true)
			end

			return nil
		end

		local function getPlayerHumanoid(player) -- 2 equivalent calls inferred from this helper
			if player.Character then
				return player.Character:FindFirstChildOfClass("Humanoid")
			end

			return nil
		end

		local function getPlayerAnimator(player) -- 1 equivalent call inferred from this helper
			local playerHumanoid = getPlayerHumanoid(player) -- inferred equivalent call

			if playerHumanoid then
				return playerHumanoid:FindFirstChildOfClass("Animator")
			end

			return nil
		end

		local function pauseStreamingAnimationForPlayer(p) -- 4 equivalent calls inferred from this helper
			if v4[p.UserId] and v4[p.UserId].animationTrack then
				playerTrace("Pausing facial streaming animations...", p) -- inferred equivalent call
				v4[p.UserId].animationTrack:AdjustWeight(0.1, 0.5)
			end
		end

		local function resumeStreamingAnimationForPlayer(p) -- 2 equivalent calls inferred from this helper
			if v4[p.UserId] and v4[p.UserId].animationTrack then
				playerTrace("Resuming facial streaming animations...", p) -- inferred equivalent call
				v4[p.UserId].animationTrack:AdjustWeight(1, 0.5)
			end
		end

		local function handleEmote(p, p2, p3)
			playerTrace(string.format("handleEmote {isChatTriggered:%s}", (tostring(p3))), p) -- inferred equivalent call

			if p2 then
				clearConnection(p, connections.EmoteFinished) -- inferred equivalent call
				pauseStreamingAnimationForPlayer(p) -- inferred equivalent call
				v5[p.UserId][connections.EmoteFinished] = emoteHelper.createEmoteFinishEvent(p, p2, p3):Connect(function()
					clearConnection(p, connections.EmoteFinished) -- inferred equivalent call

					if faceAnimatorService.AudioAnimationEnabled or faceAnimatorService.VideoAnimationEnabled then
						resumeStreamingAnimationForPlayer(p) -- inferred equivalent call
					else
						pauseStreamingAnimationForPlayer(p) -- inferred equivalent call
					end
				end)
			end
		end

		local function onPlayerChatted(player, value)
			if getPlayerHumanoid(player) then -- inferred equivalent call
				local v9 = nil

				if string.sub(value, 1, 3) == "/e " then
					v9 = string.sub(value, 4)
				elseif string.sub(value, 1, 7) == "/emote " then
					v9 = string.sub(value, 8)
				end

				if v9 and emoteHelper.LegacyDefaultEmotes[v9] then
					wait(emoteHelper.EMOTE_LOOP_TRANSITION_WAIT_TIME)
					local anyActiveDefaultChatTriggeredEmoteTrack = emoteHelper.getAnyActiveDefaultChatTriggeredEmoteTrack(player)

					if anyActiveDefaultChatTriggeredEmoteTrack then
						handleEmote(player, anyActiveDefaultChatTriggeredEmoteTrack, true)
					end
				end
			end
		end

		local function onAnimatorAdded(p, instance)
			if not (instance and (instance.Parent and instance.Parent:IsA("Humanoid"))) then
				return
			end

			if v4[p.UserId] then
				playerTrace("onAnimatorAdded already done; skipping", p) -- inferred equivalent call
			else
				clearConnection(p, connections.AnimatorDataModelReady) -- inferred equivalent call

				local function fn()
					local v9 = {}
					v9.animation = createStreamAnimation()

					if game:GetEngineFeature("UseNewLoadStreamAnimationAPI") then
						v9.animationTrack = instance:LoadStreamAnimationV2(v9.animation, p)
					else
						v9.animationTrack = instance:LoadStreamAnimation(v9.animation)
					end

					if engineFeature and not v9.animationTrack then
						return
					end

					v9.animationTrack.Priority = Enum.AnimationPriority.Idle
					v9.animationTrack:Play(0.1, 1)

					v4[p.UserId] = v9
					local audioAnimationEnabled = faceAnimatorService.AudioAnimationEnabled
						or faceAnimatorService.VideoAnimationEnabled

					if p == players.LocalPlayer and not audioAnimationEnabled then
						pauseStreamingAnimationForPlayer(p) -- inferred equivalent call
					end

					if FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving then
						v6[p.UserId] = instance
					end
				end

				if instance:IsDescendantOf(game) then
					fn()
				else
					v5[p.UserId][connections.AnimatorDataModelReady] = instance.AncestryChanged:Connect(function(_, _)
						if instance:IsDescendantOf(game) then
							clearConnection(p, connections.AnimatorDataModelReady) -- inferred equivalent call
							fn()
						end
					end)
				end
			end
		end

		local function onHumanoidAdded(p, p2)
			if not p2 then
				return
			end

			clearConnection(p, connections.PlayerEmoted) -- inferred equivalent call
			v5[p.UserId][connections.PlayerEmoted] = p2.EmoteTriggered:Connect(function(p3, p4)
				if p3 then
					handleEmote(p, p4, false)
				end
			end)

			if FFlagStopStreamTrackOnDeath then
				clearConnection(p, connections.PlayerDied) -- inferred equivalent call
				v5[p.UserId][connections.PlayerDied] = p2.Died:Connect(function()
					clearCharacterAnimations(p)
				end)
			end
		end

		local function onFaceControlsAdded(p, p2)
			assert(FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C)

			if p ~= players.LocalPlayer or v7[p.UserId] ~= nil and p2 == v7[p.UserId] then
				return
			end

			v7[p.UserId] = p2

			if v7[p.UserId] then
				if voiceChatServiceManager and voiceChatServiceManager.localMuted == false then
					playerTrace("FaceControls found -> enabling A2C (Mic is ON)...", p) -- inferred equivalent call
					faceAnimatorService.AudioAnimationEnabled = true
				else
					playerTrace("FaceControls found -> won't enable A2C (Mic is MUTED)...", p) -- inferred equivalent call
				end
			elseif faceAnimatorService.AudioAnimationEnabled then
				playerTrace("FaceControls NOT found -> disabling A2C...", p) -- inferred equivalent call
				faceAnimatorService.AudioAnimationEnabled = false
			else
				playerTrace("FaceControls NOT found -> won't disable A2C (already is disabled)...", p) -- inferred equivalent call
			end
		end

		local function onCharacterDescendantAdded(p, descendant)
			if descendant:IsDescendantOf(game) then
				if descendant:IsA("Animator") then
					onAnimatorAdded(p, descendant)
				elseif descendant:IsA("Humanoid") then
					onHumanoidAdded(p, descendant)
				elseif
					FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C
					and descendant:IsA("MeshPart")
					and descendant.Name == "Head"
				then
					onFaceControlsAdded(p, getPlayerFaceControls(p))
				elseif FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C and descendant:IsA("FaceControls") then
					onFaceControlsAdded(p, descendant)
				end
			end
		end

		local function onCharacterDescendantRemoving(p, descendant)
			if descendant:IsA("Animator") then
				if FFlagFacialAnimationStreamingValidateAnimatorBeforeRemoving then
					if descendant == v6[p.UserId] then
						clearConnection(p, connections.AnimatorDataModelReady) -- inferred equivalent call
						clearCharacterAnimations(p)
						v6[p.UserId] = nil

						if FFlagFacialAnimationStreamingSearchForReplacementWhenRemovingAnimator then
							local playerAnimator = getPlayerAnimator(p) -- inferred equivalent call

							if playerAnimator then
								onAnimatorAdded(p, playerAnimator)
							end
						end
					end
				else
					clearConnection(p, connections.AnimatorDataModelReady) -- inferred equivalent call
					clearCharacterAnimations(p)
				end
			elseif descendant:IsA("Humanoid") then
				clearConnection(p, connections.PlayerEmoted) -- inferred equivalent call

				if FFlagStopStreamTrackOnDeath then
					clearConnection(p, connections.PlayerDied) -- inferred equivalent call
				end
			elseif
				FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C
				and (descendant:IsA("MeshPart") and descendant.Name == "Head" or descendant:IsA("FaceControls"))
			then
				onFaceControlsAdded(p, getPlayerFaceControls(p))
			end
		end

		local function onCharacterAdded(player, character)
			playerTrace("Player character added", player) -- inferred equivalent call

			if FFlagFacialAnimationStreamingClearCharacterConnections then
				v8[player.UserId] = character
			end

			clearConnection(player, connections.CharacterDescendantAdded) -- inferred equivalent call
			clearConnection(player, connections.CharacterDescendantRemoving) -- inferred equivalent call

			v5[player.UserId][connections.CharacterDescendantAdded] = character.DescendantAdded:Connect(function(descendant)
				onCharacterDescendantAdded(player, descendant)
			end)

			v5[player.UserId][connections.CharacterDescendantRemoving] = character.DescendantRemoving:Connect(function(descendant)
				onCharacterDescendantRemoving(player, descendant)
			end)

			if FFlagFacialAnimationStreamingIfNoDynamicHeadDisableA2C then
				onFaceControlsAdded(player, getPlayerFaceControls(player))
			end

			onHumanoidAdded(player, getPlayerHumanoid(player))

			onAnimatorAdded(player, getPlayerAnimator(player))
		end

		local function onCharacterRemoving(player, character)
			playerTrace("Player character removing", player) -- inferred equivalent call

			if FFlagFacialAnimationStreamingClearCharacterConnections then
				local v9 = v8[player.UserId]

				if v9 == nil or character == v9 then
					v8[player.UserId] = nil

					for _, v10 in v do
						clearConnection(player, v10) -- inferred equivalent call
					end
				else
					playerTrace("Ignoring removal of a character that is no longer bound", player) -- inferred equivalent call
					return
				end
			elseif FFlagFacialAnimationStreamingClearAllConnectionsFix2 then
				clearConnection(player, connections.CharacterDescendantAdded) -- inferred equivalent call
				clearConnection(player, connections.CharacterDescendantRemoving) -- inferred equivalent call
			else
				clearAllConnections(player)
			end

			clearCharacterAnimations(player)
		end

		local function playerUpdate(player)
			playerTrace("Player update", player) -- inferred equivalent call
			local v9 = v3[player.UserId]

			if v2 and v9 and v4[player.UserId] then
				playerTrace("Player already setup", player) -- inferred equivalent call
			else
				clearAllConnections(player)

				if v9 then
					if v2 or not v4[player.UserId] then
						playerTrace("Player update - joined", player) -- inferred equivalent call

						if player.Character then
							onCharacterAdded(player, player.Character)
						end

						v5[player.UserId][connections.CharacterAdded] = player.CharacterAdded:Connect(function(character)
							onCharacterAdded(player, character)
						end)

						v5[player.UserId][connections.CharacterRemoving] = player.CharacterRemoving:Connect(function(character)
							onCharacterRemoving(player, character)
						end)

						v5[player.UserId][connections.PlayerChatted] = player.Chatted:Connect(function(p)
							onPlayerChatted(player, p)
						end)
					else
						playerTrace("Player already setup", player) -- inferred equivalent call
					end
				else
					playerTrace("Player update - left", player) -- inferred equivalent call
					clearCharacterAnimations(player)

					if FFlagFacialAnimationStreamingClearCharacterConnections then
						v5[player.UserId] = nil
						v6[player.UserId] = nil
						v7[player.UserId] = nil
						v8[player.UserId] = nil
					end
				end
			end
		end

		local v9 = {}

		function v9.setPlayerJoinedGame(p, flag: boolean)
			v3[p.UserId] = flag and true or nil
			playerUpdate(p)
		end

		function v9.joinAllExistingPlayers()
			for _, v10 in ipairs(players:GetPlayers()) do
				v9.setPlayerJoinedGame(v10, true)
			end

			players.PlayerRemoving:Connect(function(player)
				playerTrace("Player leaving game", player) -- inferred equivalent call
				v9.setPlayerJoinedGame(player, false)
			end)

			players.PlayerAdded:Connect(function(player)
				playerTrace("Player joining game", player) -- inferred equivalent call
				v9.setPlayerJoinedGame(player, true)
			end)
		end

		function v9.leaveAllPlayers()
			for _, v10 in ipairs(players:GetPlayers()) do
				v9.setPlayerJoinedGame(v10, false)
			end
		end

		v9.playerUpdate = playerUpdate

		function v9.toggleMute(p, p2)
			if v4[p] and v4[p].animationTrack then
				v4[p].animationTrack:TogglePause(p2)
			end
		end

		function v9.updateStreamTrackStatus()
			local localPlayer = players.LocalPlayer

			if not localPlayer then
				return
			end

			if faceAnimatorService.AudioAnimationEnabled or faceAnimatorService.VideoAnimationEnabled then
				resumeStreamingAnimationForPlayer(localPlayer) -- inferred equivalent call
			else
				pauseStreamingAnimationForPlayer(localPlayer) -- inferred equivalent call
			end
		end
		v9.getPlayerFaceControls = getPlayerFaceControls

		function v9.getStreamTrack(p)
			local v10 = v4[p]
			return if v10 then v10.animationTrack else nil
		end

		function v9.getConnectionCount(p)
			local count = 0

			for _ in v5[p] or {} do
				count += 1
			end

			return count
		end

		function v9.getTrackedAnimator(p)
			return v6[p]
		end

		function v9.hasPlayerState(p): boolean
			return v5[p] ~= nil or v6[p] ~= nil or v7[p] ~= nil or v8[p] ~= nil or v4[p] ~= nil
		end

		return v9
	end
}
