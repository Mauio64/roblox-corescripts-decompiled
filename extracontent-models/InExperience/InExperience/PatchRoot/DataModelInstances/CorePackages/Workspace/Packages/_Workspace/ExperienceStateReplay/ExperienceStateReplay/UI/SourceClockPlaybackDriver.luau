game:DefineFastString("ExperienceStateReplaySourceClockFps", "")
game:DefineFastFlag("ExperienceStateReplayFixedStepSourceClock", false)
game:DefineFastInt("ExperienceStateReplaySourceClockOutputFps", 0)

local defineFastInt = game:DefineFastInt("ExperienceStateReplaySourceClockFirstFrame", -1)

local defineFastInt2 = game:DefineFastInt("ExperienceStateReplaySourceClockLastFrame", -1)

local FFlagExperienceStateReplayUseRecordedCurrentCamera = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayUseRecordedCurrentCamera)

local SourceClockPlaybackDriver = {}

function SourceClockPlaybackDriver.fixedStepFrameOffset(p, p2, p3)
	return (math.floor(p * p2 / p3 + 1e-9))
end

function SourceClockPlaybackDriver.resolveRange(p, p2, p3, p4)
	if p == nil or p2 == nil or p2 < p then
		return nil
	end

	if not (p3 >= 0) then
		p3 = p
	end

	if not (p4 >= 0) then
		p4 = p2
	end

	if p3 < p or p2 < p4 or p4 < p3 then
		return nil
	end

	return p3, p4
end

function SourceClockPlaybackDriver.start(data, callback, callback2, p)
	local function reportFailure(p2) -- 7 equivalent calls inferred from this helper
		warn("[SOURCECLOCK] failed: " .. p2)

		if callback2 then
			callback2(p2)
		end
	end
	local fastString = tonumber(game:GetFastString("ExperienceStateReplaySourceClockFps"))

	if fastString == nil or fastString <= 0 then
		reportFailure("missing or invalid source fps") -- inferred equivalent call
	else
		local fastFlag = game:GetFastFlag("ExperienceStateReplayFixedStepSourceClock")

		local v = not fastFlag and 0 or game:GetFastInt("ExperienceStateReplaySourceClockOutputFps")
		local v2

		if fastFlag then
			v2 = game:GetFastInt("ExperienceStateReplaySourceClockFirstFrame")
		else
			v2 = defineFastInt
		end

		local v3

		if fastFlag then
			v3 = game:GetFastInt("ExperienceStateReplaySourceClockLastFrame")
		else
			v3 = defineFastInt2
		end

		if fastFlag and v <= 0 then
			reportFailure("missing or invalid output fps") -- inferred equivalent call
		else
			local v4 = game:GetService("ExperienceStateRecordingService")
			local v5 = game:GetService("RunService")

			if fastFlag and p then
				v4 = p.recordingService or v4
				v5 = p.runService or v5
			end

			local function noteFrameApplied() -- 2 equivalent calls inferred from this helper
				if data.noteSourceClockFrameApplied then
					data.noteSourceClockFrameApplied()
				end
			end

			local flag = false
			local v6 = false
			local total = 0

			local v7 = 0
			local v8 = nil

			local flag2 = false
			v5:BindToRenderStep("ReplaySourceClock", Enum.RenderPriority.Camera.Value - 1, function(p2)
				if flag2 or data.state.Loading then
					return
				end

				local minLoadedFrameNumber = data.minLoadedFrameNumber
				local maxLoadedFrameNumber = data.maxLoadedFrameNumber

				if minLoadedFrameNumber == nil or maxLoadedFrameNumber == nil then
					return
				end

				local range, v9 = SourceClockPlaybackDriver.resolveRange(
					minLoadedFrameNumber,
					maxLoadedFrameNumber,
					v2,
					v3
				)

				if range == nil or v9 == nil then
					v5:UnbindFromRenderStep("ReplaySourceClock")
					reportFailure(string.format( -- inferred equivalent call
						"requested range outside loaded %d..%d",
						minLoadedFrameNumber,
						maxLoadedFrameNumber
					))
				elseif flag then
					local v10

					if fastFlag then
						v7 += 1
						v10 = math.min(v9, range + SourceClockPlaybackDriver.fixedStepFrameOffset(v7, fastString, v))
					else
						total += p2
						v10 = math.min(v9, minLoadedFrameNumber + math.floor(total * fastString))
					end

					local playbackCurrentFrame = nil
					local success, result = pcall(function()
						v4:SetPlaybackFrame(v10)
						playbackCurrentFrame = v4:GetPlaybackCurrentFrame()
					end)

					if success then
						if playbackCurrentFrame == nil then
							v5:UnbindFromRenderStep("ReplaySourceClock")
							reportFailure("at frame " .. tostring(v10) .. ": no applied playback frame") -- inferred equivalent call
						else
							if FFlagExperienceStateReplayUseRecordedCurrentCamera then
								noteFrameApplied() -- inferred equivalent call
							end

							if not v6 and range <= playbackCurrentFrame then
								v6 = true
								print(string.format(
									"[SOURCECLOCK] start first=%d last=%d fps=%.6f",
									range,
									v9,
									fastString
								))
							end

							if v9 <= v10 then
								v5:UnbindFromRenderStep("ReplaySourceClock")
								print("[SOURCECLOCK] reached frame=" .. tostring(v10))

								if playbackCurrentFrame == v9 then
									print("[PLAYBACK] complete frame=" .. tostring(playbackCurrentFrame))

									if callback then
										callback(playbackCurrentFrame)
									end
								else
									reportFailure(string.format( -- inferred equivalent call
										"final scrub requested=%d applied=%d",
										v9,
										playbackCurrentFrame
									))
								end
							end
						end
					else
						v5:UnbindFromRenderStep("ReplaySourceClock")
						reportFailure("at frame " .. tostring(v10) .. ": " .. tostring(result)) -- inferred equivalent call
					end
				else
					local success, result = pcall(function()
						v4:SetPlaybackMode(Enum.ExperienceStateRecordingPlaybackMode.Stopped)

						if fastFlag then
							local v10 = fastString / v
							v7 = -math.min(
								math.ceil(4 / math.min(v10, 1)),
								(math.floor((range - minLoadedFrameNumber) / v10))
							)
							v8 = range + SourceClockPlaybackDriver.fixedStepFrameOffset(v7, fastString, v)
						else
							v8 = minLoadedFrameNumber
						end

						v4:SetPlaybackFrame(v8)
					end)

					if success then
						if FFlagExperienceStateReplayUseRecordedCurrentCamera then
							noteFrameApplied() -- inferred equivalent call
						end

						flag = true

						if range <= v8 then
							v6 = true
							print(string.format("[SOURCECLOCK] start first=%d last=%d fps=%.6f", range, v9, fastString))
						end
					else
						v5:UnbindFromRenderStep("ReplaySourceClock")
						reportFailure("failed to start: " .. tostring(result)) -- inferred equivalent call
					end
				end
			end)

			return function()
				if not flag2 then
					flag2 = true
					v5:UnbindFromRenderStep("ReplaySourceClock")
				end
			end
		end
	end
end

return SourceClockPlaybackDriver
