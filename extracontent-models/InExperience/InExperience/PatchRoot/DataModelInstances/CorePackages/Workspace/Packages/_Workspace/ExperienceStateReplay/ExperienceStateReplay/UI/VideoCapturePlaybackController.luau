local parent = script.Parent
local LoadSlices = require(parent.LoadSlices)
local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local Players = game:GetService("Players")

local defineFastFlag = game:DefineFastFlag("ExperienceStateReplayResumeNearSliceBoundary", false)
local defineFastFlag2 = game:DefineFastFlag("ExperienceStateReplayClothingProbe", false)

local FFlagExperienceStateReplayRestoreRecordedClothing = require(parent.Parent.Flags.FFlagExperienceStateReplayRestoreRecordedClothing)

local FFlagExperienceStateReplaySourceClockPlayback = require(parent.Parent.Flags.FFlagExperienceStateReplaySourceClockPlayback)

local function reportRecordedClothing(p: number)
	local count = 0

	for _, humanoid in workspace:GetDescendants() do
		if not humanoid:IsA("Humanoid") then
			continue
		end

		local parent2 = humanoid.Parent

		if not (parent2 and parent2:IsA("Model")) then
			continue
		end

		local shirt = parent2:FindFirstChildOfClass("Shirt")
		local pants = parent2:FindFirstChildOfClass("Pants")
		local humanoidDescription = humanoid:FindFirstChildOfClass("HumanoidDescription")
		local success, result = pcall(function()
			return humanoid:GetAppliedDescription()
		end)

		print("[CLOTHINGPROBE] frame=" .. tostring(p) .. " shirtId=" .. tostring(not (success and result) and "error" or result.Shirt) .. " pantsId=" .. tostring(not (success and result) and "error" or result.Pants) .. " recordedShirtId=" .. tostring(not humanoidDescription and "missing" or humanoidDescription.Shirt) .. " recordedPantsId=" .. tostring(not humanoidDescription and "missing" or humanoidDescription.Pants) .. " shirtTemplate=" .. tostring(not shirt and "missing" or shirt.ShirtTemplate) .. " pantsTemplate=" .. tostring(not pants and "missing" or pants.PantsTemplate))

		count += 1

		if count >= 8 then
			break
		end
	end

	print("[CLOTHINGPROBE] frame=" .. tostring(p) .. " humanoids=" .. tostring(count))
end

local function isLocalCharacter(parent2): boolean -- 1 equivalent call inferred from this helper
	local localPlayer = Players.LocalPlayer
	return localPlayer ~= nil and localPlayer.Character == parent2
end

local function restoreRecordedClothing(p)
	for _, humanoid in workspace:GetDescendants() do
		if not humanoid:IsA("Humanoid") then
			continue
		end

		local parent2 = humanoid.Parent

		if p[humanoid] or not parent2 or not parent2:IsA("Model") then
			continue
		end

		if isLocalCharacter(parent2) then -- inferred equivalent call
			p[humanoid] = true
			print("[CLOTHINGSKIP] reason=local-player")
		else
			local success, result = pcall(function()
				return humanoid:GetAppliedDescription()
			end)

			if success and result then
				local shirt = parent2:FindFirstChildOfClass("Shirt")
				local pants = parent2:FindFirstChildOfClass("Pants")
				local v

				if result.Shirt > 0 then
					v = shirt == nil or shirt.ShirtTemplate == ""
				else
					v = false
				end

				local v2

				if result.Pants > 0 then
					v2 = pants == nil or pants.PantsTemplate == ""
				else
					v2 = false
				end

				if v or v2 then
					p[humanoid] = true
					task.spawn(function()
						local success2, result2 = pcall(function()
							humanoid:ApplyDescriptionResetAsync(result)
						end)
						print("[CLOTHINGRESTORE] applied=" .. tostring(success2) .. " mode=reset-with-camera-visibility" .. " shirtId=" .. tostring(result.Shirt) .. " pantsId=" .. tostring(result.Pants) .. " error=" .. tostring(success2 and "none" or result2))
					end)
				end
			end
		end
	end
end

return {
	start = function(data, value: string, data2)
		local v = FFlagExperienceStateReplaySourceClockPlayback and string.sub(value, 1, 4) == "RWS;"
		local loadForCapture

		if data2 and data2.loadForCapture then
			loadForCapture = data2.loadForCapture
		else
			loadForCapture = LoadSlices.loadForCapture
		end

		local v2

		if data2 and data2.connectPlaybackStatusUpdated then
			v2 = data2.connectPlaybackStatusUpdated
		else
			v2 = function(onPlaybackStatusUpdated)
				local playbackStatusUpdatedConnection = ExperienceStateRecordingService.PlaybackStatusUpdated:Connect(onPlaybackStatusUpdated)
				return function()
					playbackStatusUpdatedConnection:Disconnect()
				end
			end
		end

		local screenGui = data.screenGui

		if screenGui == nil then
			warn("[VIDEOCAPTURE] failed reason=replay GUI is unavailable")
			return
		end

		local flag = false
		local v3 = false
		local v4 = false
		local v5 = 0
		local v6 = 0
		local v7 = nil
		local v8 = -600
		local v9 = -1
		local v10 = 0
		local v11 = {}
		local v12

		if data2 and data2.restoreRecordedClothing then
			v12 = data2.restoreRecordedClothing
		else
			v12 = function()
				restoreRecordedClothing(v11)
			end
		end

		local function v13() end
		local v14 = nil
		local fn = not (data2 and data2.anonymizationFailure) and function(): nil
			return nil
		end or data2.anonymizationFailure

		local function fail(p) -- 4 equivalent calls inferred from this helper
			if flag then
				return
			end

			flag = true
			v13()

			if v14 ~= nil then
				v14()
			end

			warn("[VIDEOCAPTURE] failed reason=" .. tostring(p))
		end
		local function failIfAnonymizationFailed(): boolean -- 4 equivalent calls inferred from this helper
			local v15 = fn()

			if v15 == nil then
				return false
			end

			fail("playback anonymization failed: " .. v15) -- inferred equivalent call
			return true
		end

		local function finishIfComplete()
			if flag or not (v3 and v4) then
				return
			end

			local maxLoadedFrameNumber = data.maxLoadedFrameNumber
			local v15

			if v then
				v15 = v7 ~= nil
			elseif maxLoadedFrameNumber == nil then
				v15 = false
			elseif maxLoadedFrameNumber <= v6 then
				v15 = true
			elseif v5 >= 1 then
				local v16 = v6
				v15 = maxLoadedFrameNumber - 1 <= v16
			else
				v15 = false
			end

			if v15 then
				if failIfAnonymizationFailed() then -- inferred equivalent call
					return
				end

				if data.hasSyncedRecordedCamera == nil or not data.hasSyncedRecordedCamera() then
					fail("recorded playback camera was never synchronized") -- inferred equivalent call
				else
					flag = true
					v13()
					print("[VIDEOCAPTURE] finished frame=" .. tostring((math.floor(v6))))
				end
			end
		end
		local function resumeIfStalled()
			if flag or v then
				return
			end

			local maxLoadedFrameNumber = data.maxLoadedFrameNumber

			if
				v3
				and (v5 >= 1 or defineFastFlag and v5 >= 0.99)
				and maxLoadedFrameNumber ~= nil
				and v6 < maxLoadedFrameNumber
				and data.SetPlaying ~= nil
			then
				v5 = 0
				data.SetPlaying()
			end
		end

		screenGui.Enabled = false

		if failIfAnonymizationFailed() then -- inferred equivalent call
			return
		end

		local success, result = pcall(function(): boolean
			loadForCapture(data, value, function()
				if not flag and not failIfAnonymizationFailed() then -- inferred equivalent call
					if data.activateFollowRecordedCamera then
						data.activateFollowRecordedCamera(v)
					end

					local maxLoadedFrameNumber = data.maxLoadedFrameNumber

					if maxLoadedFrameNumber == nil or maxLoadedFrameNumber <= 0 then
						fail("maxLoadedFrameNumber is not positive after loading the capture") -- inferred equivalent call
					elseif v or data.SetPlaying ~= nil then
						v13 = v2(function(p, p2)
							if not flag and not failIfAnonymizationFailed() then -- inferred equivalent call
								v5 = p
								v6 = p2

								if FFlagExperienceStateReplayRestoreRecordedClothing and v3 and v10 + 60 <= p2 then
									v10 = p2
									v12()
								end

								if defineFastFlag2 and v9 < 600 and p2 >= 600 then
									v9 = p2
									reportRecordedClothing(math.floor(p2))
								end

								if v8 + 600 <= p2 then
									v8 = p2
									print("[VIDEOCAPTURE] progress frame=" .. tostring((math.floor(p2))) .. " percentage=" .. tostring(p))
								end

								finishIfComplete()

								local maxLoadedFrameNumber2 = data.maxLoadedFrameNumber

								if
									not flag
									and maxLoadedFrameNumber2 ~= nil
									and p2 < maxLoadedFrameNumber2 - 1
									and not flag
								then
									if v then
										return
									end

									local maxLoadedFrameNumber3 = data.maxLoadedFrameNumber

									if
										v3
										and (v5 >= 1 or defineFastFlag and v5 >= 0.99)
										and maxLoadedFrameNumber3 ~= nil
										and v6 < maxLoadedFrameNumber3
										and data.SetPlaying ~= nil
									then
										v5 = 0
										data.SetPlaying()
									end
								end
							end
						end)

						if flag then
							v13()
						end

						v3 = true
						v10 = math.floor(data.minLoadedFrameNumber or 0)

						if defineFastFlag2 then
							reportRecordedClothing(math.floor(data.minLoadedFrameNumber or 0))
						end

						if FFlagExperienceStateReplayRestoreRecordedClothing then
							v12()
						end

						print("[VIDEOCAPTURE] started frame=" .. tostring((math.floor(data.minLoadedFrameNumber or 0))) .. " epochMs=" .. tostring((math.floor(data.minLoadedEpoch or 0))) .. " maxFrame=" .. tostring((math.floor(data.maxLoadedFrameNumber or 0))) .. " maxEpochMs=" .. tostring((math.floor(data.maxLoadedEpoch or 0))))

						if v then
							local v15

							if data2 and data2.startSourceClock then
								v15 = data2.startSourceClock
							else
								local SourceClockPlaybackDriver = require(parent.SourceClockPlaybackDriver)
								v15 = SourceClockPlaybackDriver.start
							end

							v14 = v15(data, function(p)
								v6 = p
								v7 = p
								finishIfComplete()
							end, fail)
						else
							local setPlaying = data.SetPlaying

							if setPlaying then
								setPlaying()
							end
						end
					else
						fail("replay controls are unavailable after loading the capture") -- inferred equivalent call
					end
				end
			end, fail, function()
				v4 = true
				finishIfComplete()

				if not (flag or flag) then
					if v then
						return
					end

					local maxLoadedFrameNumber = data.maxLoadedFrameNumber

					if
						v3
						and (v5 >= 1 or defineFastFlag and v5 >= 0.99)
						and maxLoadedFrameNumber ~= nil
						and v6 < maxLoadedFrameNumber
						and data.SetPlaying ~= nil
					then
						v5 = 0
						data.SetPlaying()
					end
				end
			end, function()
				if not flag then
					if v then
						return
					end

					local maxLoadedFrameNumber = data.maxLoadedFrameNumber

					if
						v3
						and (v5 >= 1 or defineFastFlag and v5 >= 0.99)
						and maxLoadedFrameNumber ~= nil
						and v6 < maxLoadedFrameNumber
						and data.SetPlaying ~= nil
					then
						v5 = 0
						data.SetPlaying()
					end
				end
			end)

			return true
		end)

		if not (success or flag) then
			flag = true
			v13()

			if v14 ~= nil then
				v14()
			end

			warn("[VIDEOCAPTURE] failed reason=" .. tostring(result))
		end
	end
}
