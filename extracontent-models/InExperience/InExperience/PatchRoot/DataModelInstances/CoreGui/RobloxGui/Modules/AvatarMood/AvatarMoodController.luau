local v = {
	EmoteStopped = "currentEmoteTrackStopped",
	EmoteKeyframeReached = "emoteKeyframeReached",
	AnimationInstanceChanged = "animationInstanceChanged",
	EmoteTriggered = "localEmote",
	AnimateScriptAdded = "animateScriptAdded",
	AnimateScriptMoodAdded = "animateScriptMoodAdded",
	AnimateScriptMoodRemoved = "animateScriptMoodRemoved",
	MoodChildAdded = "moodChildAdded",
	HeadChildAdded = "headChildAdded",
	CharacterHumanoidAdded = "characterHumanoidAdded",
	HumanoidAnimatorAdded = "humanoidAnimatorAdded",
	CharacterChildAdded = "characterChildAdded",
	CharacterChildRemoved = "characterChildRemoved",
	DescendantAdded = "DescendantAdded",
	DescendantRemoving = "DescendantRemoving",
	AnimationStreamTrackPlayed = "AnimationStreamTrackPlayed",
	StreamTrackStopped = "StreamTrackStopped"
}

local v2 = {
	wave = true,
	point = true,
	dance = true,
	dance2 = true,
	dance3 = true,
	laugh = true,
	cheer = true
}

return {
	EMOTE_LOOP_TRANSITION_TIME = 0.3,
	MOOD_START_DELAY = 0.1,
	new = function(data)
		local localPlayer = data.localPlayer
		local wait = data.wait or wait
		local delay = data.delay or task.delay

		local v3 = nil
		local track = nil
		local moodPriority = Enum.AnimationPriority.Core
		local v4 = nil
		local v5 = true
		local v6 = false

		local v7 = {}

		local function getPlayerHumanoid(player) -- 1 equivalent call inferred from this helper
			if player.Character then
				return player.Character:FindFirstChildOfClass("Humanoid")
			end

			return nil
		end

		local function getPlayerAnimator(player) -- 2 equivalent calls inferred from this helper
			local playerHumanoid = getPlayerHumanoid(player) -- inferred equivalent call

			if playerHumanoid then
				return playerHumanoid:FindFirstChildOfClass("Animator")
			end

			return nil
		end

		local function switchPriority(p) -- 9 equivalent calls inferred from this helper
			moodPriority = p

			if track then
				track.Priority = moodPriority
			end
		end

		local function disconnectAndRemoveConnection(p) -- 47 equivalent calls inferred from this helper
			if v7[p] ~= nil then
				v7[p]:Disconnect()
				v7[p] = nil
			end
		end

		local function resumeMoodAfterEmote()
			v4 = nil

			if track ~= nil then
				track:Play()
			end

			disconnectAndRemoveConnection("currentEmoteTrackStopped") -- inferred equivalent call
			disconnectAndRemoveConnection("emoteKeyframeReached") -- inferred equivalent call
		end

		local function onEmoteTriggered(p, p2)
			if not v5 or track == nil then
				return
			end

			if p and p2 then
				track:Stop()
				v4 = p2
				v6 = true
				disconnectAndRemoveConnection("currentEmoteTrackStopped") -- inferred equivalent call
				disconnectAndRemoveConnection("emoteKeyframeReached") -- inferred equivalent call
				v7.currentEmoteTrackStopped = v4.Stopped:Connect(function()
					v4 = nil

					if track ~= nil then
						track:Play()
					end

					disconnectAndRemoveConnection(v.EmoteStopped) -- inferred equivalent call
					disconnectAndRemoveConnection(v.EmoteKeyframeReached) -- inferred equivalent call

					v6 = false
				end)

				v7.emoteKeyframeReached = v4.KeyframeReached:Connect(function(p3)
					if p3 == "End" and not v4.Looped then
						v4 = nil

						if track ~= nil then
							track:Play()
						end

						disconnectAndRemoveConnection(v.EmoteStopped) -- inferred equivalent call
						disconnectAndRemoveConnection(v.EmoteKeyframeReached) -- inferred equivalent call

						v6 = false
					end
				end)
			end
		end

		local function checkEmotePlaying(humanoid)
			local playingAnimationTracks = humanoid:GetPlayingAnimationTracks()
			local v8 = false

			for _, playingAnimationTrack in pairs(playingAnimationTracks) do
				if not (playingAnimationTrack.IsPlaying and playingAnimationTrack.Animation.Parent and v2[playingAnimationTrack.Animation.Parent.Name]) then
					continue
				end

				disconnectAndRemoveConnection("currentEmoteTrackStopped") -- inferred equivalent call
				disconnectAndRemoveConnection("emoteKeyframeReached") -- inferred equivalent call
				v4 = playingAnimationTrack
				v6 = false
				track:Stop()

				v7.currentEmoteTrackStopped = v4.Stopped:Connect(function()
					wait(0.3)

					if not (checkEmotePlaying(humanoid) or v6) then
						v4 = nil

						if track ~= nil then
							track:Play()
						end

						disconnectAndRemoveConnection(v.EmoteStopped) -- inferred equivalent call
						disconnectAndRemoveConnection(v.EmoteKeyframeReached) -- inferred equivalent call
					end
				end)

				v7.emoteKeyframeReached = v4.KeyframeReached:Connect(function(p)
					if p == "End" then
						wait(0.3)

						if not (checkEmotePlaying(humanoid) or v6) then
							v4 = nil

							if track ~= nil then
								track:Play()
							end

							disconnectAndRemoveConnection(v.EmoteStopped) -- inferred equivalent call
							disconnectAndRemoveConnection(v.EmoteKeyframeReached) -- inferred equivalent call
						end
					end
				end)
				v8 = true
			end

			return v8
		end

		local function stopAndDestroyCurrentMoodTrack() -- 6 equivalent calls inferred from this helper
			if track ~= nil then
				track:Stop()
				track:Destroy()
				track = nil
			end
		end

		local function stopAndDestroyCurrentMoodTrackConnections()
			stopAndDestroyCurrentMoodTrack() -- inferred equivalent call
			disconnectAndRemoveConnection("currentEmoteTrackStopped") -- inferred equivalent call
			disconnectAndRemoveConnection("emoteKeyframeReached") -- inferred equivalent call
			disconnectAndRemoveConnection("animationInstanceChanged") -- inferred equivalent call
			disconnectAndRemoveConnection("localEmote") -- inferred equivalent call
			v3 = nil
		end

		local function updateCharacterMoodOnAnimatorAdded(_, _, instance, animator) -- 2 equivalent calls inferred from this helper
			track = animator:LoadAnimation(v3)
			track.Priority = moodPriority

			delay(0.1, function()
				if v4 == nil and v3 then
					if not track then
						track = animator:LoadAnimation(v3)
					end

					if track then
						track.Priority = moodPriority
						track:Play()
					end
				end

				disconnectAndRemoveConnection("localEmote") -- inferred equivalent call
				v7.localEmote = instance.EmoteTriggered:Connect(onEmoteTriggered)
			end)
		end

		local function updateCharacterMoodOnHumanoidAdded(instance, p, humanoid)
			local animator = humanoid:FindFirstChild("Animator")

			if animator then
				updateCharacterMoodOnAnimatorAdded(nil, nil, humanoid, animator) -- inferred equivalent call
			end

			if v7.humanoidAnimatorAdded then
				disconnectAndRemoveConnection("humanoidAnimatorAdded") -- inferred equivalent call
			end

			v7.humanoidAnimatorAdded = humanoid.ChildAdded:Connect(function(child)
				if child.Name == "Animator" then
					updateCharacterMoodOnAnimatorAdded(nil, nil, humanoid, child) -- inferred equivalent call
				end
			end)
		end

		local function updateCharacterMood(character, p)
			if character == nil or p == nil or not v5 then
				return
			end

			if v7.animationInstanceChanged then
				disconnectAndRemoveConnection("animationInstanceChanged") -- inferred equivalent call
			end

			if v7.characterHumanoidAdded then
				disconnectAndRemoveConnection("characterHumanoidAdded") -- inferred equivalent call
			end

			stopAndDestroyCurrentMoodTrack() -- inferred equivalent call
			v3 = p
			v7.animationInstanceChanged = v3.Changed:Connect(function(_)
				updateCharacterMood(character, p)
			end)

			local humanoid = character:FindFirstChildWhichIsA("Humanoid")

			if humanoid then
				updateCharacterMoodOnHumanoidAdded(character, p, humanoid)
			end

			v7.characterHumanoidAdded = character.ChildAdded:Connect(function(humanoid2)
				if humanoid2:IsA("Humanoid") then
					updateCharacterMoodOnHumanoidAdded(character, p, humanoid)
				end
			end)
		end

		local function initAvatarMood(instance)
			local moodsEnabled = instance:FindFirstChild("MoodsEnabled")
			disconnectAndRemoveConnection("animateScriptMoodAdded") -- inferred equivalent call
			disconnectAndRemoveConnection("animateScriptMoodRemoved") -- inferred equivalent call

			if moodsEnabled then
				v5 = false
				return
			end

			local mood = instance:FindFirstChild("mood")

			if mood then
				if #mood:GetChildren() > 0 then
					updateCharacterMood(localPlayer.Character, mood:FindFirstChildWhichIsA("Animation"))
				end

				disconnectAndRemoveConnection("moodChildAdded") -- inferred equivalent call
				v7.moodChildAdded = mood.ChildAdded:Connect(function(animation)
					if animation:IsA("Animation") then
						updateCharacterMood(localPlayer.Character, animation)
					end
				end)
			else
				stopAndDestroyCurrentMoodTrack() -- inferred equivalent call
				disconnectAndRemoveConnection(v.EmoteStopped) -- inferred equivalent call
				disconnectAndRemoveConnection(v.EmoteKeyframeReached) -- inferred equivalent call
				disconnectAndRemoveConnection(v.AnimationInstanceChanged) -- inferred equivalent call
				disconnectAndRemoveConnection(v.EmoteTriggered) -- inferred equivalent call
				v3 = nil
			end

			v7.animateScriptMoodAdded = instance.ChildAdded:Connect(function(child)
				if child.Name == "mood" then
					if #child:GetChildren() > 0 then
						local v8 = child:GetChildren()[1]
						updateCharacterMood(localPlayer.Character, v8)
					end

					disconnectAndRemoveConnection("moodChildAdded") -- inferred equivalent call
					v7.moodChildAdded = child.ChildAdded:Connect(function(child2)
						updateCharacterMood(localPlayer.Character, child2)
					end)
				elseif child.Name == "MoodsEnabled" then
					v5 = false
				end
			end)

			v7.animateScriptMoodRemoved = instance.ChildRemoved:Connect(function(child)
				if child.Name == "mood" then
					local mood2 = instance:FindFirstChild("mood")

					if mood2 then
						updateCharacterMood(localPlayer.Character, mood2:FindFirstChildWhichIsA("Animation"))
						return
					end

					stopAndDestroyCurrentMoodTrack() -- inferred equivalent call
					disconnectAndRemoveConnection(v.EmoteStopped) -- inferred equivalent call
					disconnectAndRemoveConnection(v.EmoteKeyframeReached) -- inferred equivalent call
					disconnectAndRemoveConnection(v.AnimationInstanceChanged) -- inferred equivalent call
					disconnectAndRemoveConnection(v.EmoteTriggered) -- inferred equivalent call
					v3 = nil
				end
			end)
		end

		local function waitForAnimateScript()
			local animate = localPlayer.Character:FindFirstChild("Animate")

			if animate then
				initAvatarMood(animate)
			end

			disconnectAndRemoveConnection("animateScriptAdded") -- inferred equivalent call
			v7.animateScriptAdded = localPlayer.Character.ChildAdded:Connect(function(child)
				if child.Name == "Animate" then
					initAvatarMood(child)
				end
			end)
		end

		local function onHeadAdded(instance)
			if instance:FindFirstChildWhichIsA("FaceControls") then
				waitForAnimateScript()
			end

			disconnectAndRemoveConnection("headChildAdded") -- inferred equivalent call
			v7.headChildAdded = instance.ChildAdded:Connect(function(faceControls)
				if faceControls:IsA("FaceControls") then
					waitForAnimateScript()
				end
			end)
		end

		local function syncWithStreamTrack(p)
			disconnectAndRemoveConnection("StreamTrackStopped") -- inferred equivalent call
			switchPriority(Enum.AnimationPriority.Idle) -- inferred equivalent call

			v7.StreamTrackStopped = p.Stopped:Connect(function()
				disconnectAndRemoveConnection("StreamTrackStopped") -- inferred equivalent call
				switchPriority(Enum.AnimationPriority.Core) -- inferred equivalent call
			end)
		end

		local function onAnimatorAdded(object)
			disconnectAndRemoveConnection("AnimationStreamTrackPlayed") -- inferred equivalent call
			v7.AnimationStreamTrackPlayed = object.AnimationStreamTrackPlayed:Connect(function(p)
				disconnectAndRemoveConnection(v.StreamTrackStopped) -- inferred equivalent call

				switchPriority(Enum.AnimationPriority.Idle) -- inferred equivalent call

				v7[v.StreamTrackStopped] = p.Stopped:Connect(function()
					disconnectAndRemoveConnection("StreamTrackStopped") -- inferred equivalent call
					switchPriority(Enum.AnimationPriority.Core) -- inferred equivalent call
				end)
			end)

			local playingAnimationTracksCoreScript = object:GetPlayingAnimationTracksCoreScript()
			local v8 = nil

			for _, animationStreamTrack in playingAnimationTracksCoreScript do
				if animationStreamTrack:IsA("AnimationStreamTrack") then
					v8 = animationStreamTrack
					break
				end
			end

			if v8 then
				disconnectAndRemoveConnection(v.StreamTrackStopped) -- inferred equivalent call

				switchPriority(Enum.AnimationPriority.Idle) -- inferred equivalent call

				v7[v.StreamTrackStopped] = v8.Stopped:Connect(function()
					disconnectAndRemoveConnection("StreamTrackStopped") -- inferred equivalent call
					switchPriority(Enum.AnimationPriority.Core) -- inferred equivalent call
				end)
			else
				switchPriority(Enum.AnimationPriority.Core) -- inferred equivalent call
			end
		end

		local function onAnimatorRemoving(p, _)
			disconnectAndRemoveConnection("AnimationStreamTrackPlayed") -- inferred equivalent call
			disconnectAndRemoveConnection("StreamTrackStopped") -- inferred equivalent call
			switchPriority(Enum.AnimationPriority.Core) -- inferred equivalent call
			local playerAnimator = getPlayerAnimator(p) -- inferred equivalent call

			if playerAnimator then
				onAnimatorAdded(playerAnimator)
			end
		end

		local function onCharacterAdded(localPlayer2, instance)
			local head = instance:FindFirstChild("Head")

			if head then
				onHeadAdded(head)
			end

			v7.characterChildAdded = instance.ChildAdded:Connect(function(child)
				if child.Name == "Head" then
					onHeadAdded(child)
				end
			end)

			v7.characterChildRemoved = instance.ChildRemoved:Connect(function(child)
				if child.Name == "Head" then
					stopAndDestroyCurrentMoodTrack() -- inferred equivalent call
					local head2 = instance:FindFirstChild("Head")

					if head2 then
						onHeadAdded(head2)
					end
				end
			end)

			v7.DescendantAdded = instance.DescendantAdded:Connect(function(animator)
				if animator:IsA("Animator") then
					onAnimatorAdded(animator)
				end
			end)
			local animator = instance:FindFirstChildWhichIsA("Animator", true)

			if animator then
				onAnimatorAdded(animator)
			end

			v7.DescendantRemoving = instance.DescendantRemoving:Connect(function(animator2)
				if animator2:IsA("Animator") then
					disconnectAndRemoveConnection(v.AnimationStreamTrackPlayed) -- inferred equivalent call
					disconnectAndRemoveConnection(v.StreamTrackStopped) -- inferred equivalent call

					switchPriority(Enum.AnimationPriority.Core) -- inferred equivalent call
					local playerAnimator = getPlayerAnimator(localPlayer2) -- inferred equivalent call

					if playerAnimator then
						onAnimatorAdded(playerAnimator)
					end
				end
			end)
		end

		return {
			onCharacterAdded = function(p)
				onCharacterAdded(localPlayer, p)
			end,
			onCharacterRemoving = function(_)
				stopAndDestroyCurrentMoodTrack() -- inferred equivalent call

				for _, connection in pairs(v7) do
					if connection then
						connection:Disconnect()
					end
				end

				table.clear(v7)
			end,
			onChatted = function(value)
				if not v5 or track == nil then
					return
				end

				local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildWhichIsA("Humanoid")

				if humanoid then
					local v8 = ""

					if string.sub(value, 1, 3) == "/e " then
						v8 = string.sub(value, 4)
					elseif string.sub(value, 1, 7) == "/emote " then
						v8 = string.sub(value, 8)
					end

					if v2[v8] then
						wait(0.3)
						checkEmotePlaying(humanoid)
					end
				end
			end,
			getMoodTrack = function()
				return track
			end,
			getMoodPriority = function()
				return moodPriority
			end,
			isEnabled = function()
				return v5
			end,
			getConnectionCount = function()
				local count = 0

				for _ in v7 do
					count += 1
				end

				return count
			end
		}
	end
}
