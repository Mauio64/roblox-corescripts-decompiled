local Flags = script.Parent.Parent.Parent.Common.Flags
local FFlagEmoteSkinningDisableUseClassLookup = require(Flags.FFlagEmoteSkinningDisableUseClassLookup)

local FFlagEmoteSkinningDisableCleanupCharacterConnections = require(Flags.FFlagEmoteSkinningDisableCleanupCharacterConnections)
local FIntUGCEmoteSkinningDisableTranslationThresholdMillistuds = require(Flags.FIntUGCEmoteSkinningDisableTranslationThresholdMillistuds)

return {
	new = function(data)
		local players = data.Players
		local insertService = data.InsertService
		local spawn = data.spawn or task.spawn
		local translationThreshold = data.translationThreshold
			or FIntUGCEmoteSkinningDisableTranslationThresholdMillistuds * 0.001

		local v = {}

		local function getClipMetadata(animationId: string)
			if v[animationId] then
				return v[animationId]
			end

			local v2 = tonumber(animationId:match("%d+"))

			if not v2 then
				return nil
			end

			local success, result = pcall(function()
				return insertService:LoadAsset(v2)
			end)

			if not (success and result) then
				return nil
			end

			local animationClip = result:FindFirstChildWhichIsA("AnimationClip", true)

			if not animationClip then
				result:Destroy()
				return nil
			end

			local isUGCEmote = animationClip:GetAttribute("isUGCEmote")
			local maxPartTranslation = animationClip:GetAttribute("maxPartTranslation")

			result:Destroy()

			local v3 = {
				isUGCEmote = isUGCEmote == true,
				maxTranslation = typeof(maxPartTranslation) == "number" and maxPartTranslation or 0
			}

			v[animationId] = v3
			return v3
		end

		local function setAllJointsSkinning(folder, enableSkinning: boolean)
			for _, descendant in folder:GetDescendants() do
				if not (descendant:IsA("Motor6D") or descendant:IsA("AnimationConstraint") or descendant:IsA("BallSocketConstraint") or descendant:IsA("Weld") or descendant:IsA("RigidConstraint")) then
					continue
				end

				descendant.EnableSkinning = enableSkinning
			end
		end

		local v2 = {}
		local v3 = {}

		local function clearActiveEmoteConnection(p) -- 3 equivalent calls inferred from this helper
			if v2[p] then
				v2[p]:Disconnect()
				v2[p] = nil
			end
		end

		local function clearAnimationPlayedConnection(p) -- 2 equivalent calls inferred from this helper
			if v3[p] then
				v3[p]:Disconnect()
				v3[p] = nil
			end
		end

		local function onCharacterRemoving(p)
			clearActiveEmoteConnection(p) -- inferred equivalent call

			if FFlagEmoteSkinningDisableCleanupCharacterConnections then
				clearAnimationPlayedConnection(p) -- inferred equivalent call
			end
		end

		local function onAnimationPlayed(instance, data2) -- 1 equivalent call inferred from this helper
			local animation = data2.Animation

			if not animation then
				return
			end

			local animationId = animation.AnimationId

			if animationId == "" then
				return
			end

			spawn(function()
				local clipMetadata = getClipMetadata(animationId)

				if
					not (clipMetadata and clipMetadata.isUGCEmote)
					or clipMetadata.maxTranslation <= translationThreshold
					or not data2.IsPlaying
				then
					return
				end

				clearActiveEmoteConnection(instance) -- inferred equivalent call
				setAllJointsSkinning(instance, false)

				v2[instance] = data2.Stopped:Connect(function()
					setAllJointsSkinning(instance, true)
					clearActiveEmoteConnection(instance) -- inferred equivalent call
				end)
			end)
		end

		local function onCharacterAdded(character)
			local animator

			if FFlagEmoteSkinningDisableUseClassLookup then
				local humanoid = character:FindFirstChildOfClass("Humanoid")

				if not humanoid then
					return
				end

				animator = humanoid:FindFirstChildOfClass("Animator")

				if not animator then
					return
				end
			else
				animator = character:WaitForChild("Humanoid"):WaitForChild("Animator")
			end

			local animationPlayedConnection = animator.AnimationPlayed:Connect(function(data2)
				onAnimationPlayed(character, data2) -- inferred equivalent call
			end)

			if FFlagEmoteSkinningDisableCleanupCharacterConnections then
				clearAnimationPlayedConnection(character) -- inferred equivalent call
				v3[character] = animationPlayedConnection
			end
		end

		local function onPlayerAdded(player)
			if player.Character then
				onCharacterAdded(player.Character)
			end

			player.CharacterAdded:Connect(onCharacterAdded)
			player.CharacterRemoving:Connect(onCharacterRemoving)
		end

		return {
			start = function()
				for _, v4 in players:GetPlayers() do
					spawn(onPlayerAdded, v4)
				end

				players.PlayerAdded:Connect(onPlayerAdded)
			end,
			["onPlayerAdded"] = onPlayerAdded,
			onCharacterAdded = onCharacterAdded,
			onCharacterRemoving = onCharacterRemoving,
			getClipMetadata = getClipMetadata,
			hasActiveEmote = function(p): boolean
				return v2[p] ~= nil
			end,
			hasAnimationPlayedConnection = function(p): boolean
				return v3[p] ~= nil
			end
		}
	end
}
