local TeleportService = game:GetService("TeleportService")
local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local HttpService = game:GetService("HttpService")
local ContentProvider = game:GetService("ContentProvider")
local Players = game:GetService("Players")

local defineFastFlag = game:DefineFastFlag("ExperienceStateReplayPreloadAssets", false)

local FFlagExperienceStateReplaySourceClockPlayback = require(script.Parent.Parent.Flags.FFlagExperienceStateReplaySourceClockPlayback)

local FFlagExperienceStateReplayRecordedViewportEvent = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)

local LoadSlices = {}

local defineFastString = game:DefineFastString(
	"ExperienceStateReplayCaptureMetadataUrl",
	"https://apis.roblox.com/data-model-capture-service/v1/GetCaptureMetadataByEngineContextGuid"
)

function debugPrint(_) end

function LoadSlices:SetLoadedState(data)
	debugPrint("playResult minFrameNumber " .. tostring(data.minFrameNumber) .. " maxFrameNumber " .. tostring(data.maxFrameNumber) .. " minEpoch " .. tostring(data.minEpoch) .. " - " .. tostring(DateTime.fromUnixTimestampMillis(data.minEpoch):ToIsoDate()) .. " maxEpoch " .. tostring(data.maxEpoch) .. " - " .. tostring(DateTime.fromUnixTimestampMillis(data.maxEpoch):ToIsoDate()))

	self.minLoadedFrameNumber = data.minFrameNumber
	self.maxLoadedFrameNumber = data.maxFrameNumber
	self.minLoadedEpoch = data.minEpoch
	self.maxLoadedEpoch = data.maxEpoch

	if self.minOverallEpoch == nil then
		self.minOverallEpoch = self.minLoadedEpoch
		self.maxOverallEpoch = self.maxLoadedEpoch
	elseif self.sourceType == Enum.ExperienceStateRecordingLoadSourceType.File then
		self.minOverallEpoch = math.min(self.minLoadedEpoch, self.minOverallEpoch)
		self.maxOverallEpoch = math.max(self.maxLoadedEpoch, self.maxOverallEpoch)
	end

	self.loadedLengthSeconds = (self.maxLoadedEpoch - self.minLoadedEpoch) / 1000

	self.overallLengthSeconds = (self.maxOverallEpoch - self.minOverallEpoch) / 1000

	self.replayToLoadedStartSeconds = (self.minLoadedEpoch - self.minOverallEpoch) / 1000

	debugPrint("minOverallEpoch " .. tostring(self.minOverallEpoch) .. " maxOverallEpoch " .. tostring(self.maxOverallEpoch) .. " overallLengthSeconds " .. tostring(self.overallLengthSeconds) .. " loadedLengthSeconds " .. tostring(self.loadedLengthSeconds))

	local v = self.loadedLengthSeconds / self.overallLengthSeconds
	self.ScrubberLoadProgress.Size = UDim2.new(v, 0, 1, 0)
	local v2 = self.replayToLoadedStartSeconds / self.overallLengthSeconds
	self.ScrubberLoadProgress.Position = UDim2.new(v2, 0, 0, 0)
	debugPrint("loadedPercent " .. tostring(v) .. " loadedStartPercent " .. tostring(v2))
end

function _getMetadataForUser(p)
	local listRecordingsAsync = ExperienceStateRecordingService:ListRecordingsAsync(p, "")

	print(listRecordingsAsync)
end

function LoadSlices.decodeCaptureMetadata(json)
	local jsonDecode = HttpService:JSONDecode(json)
	local metadata = jsonDecode and jsonDecode.metadata

	if type(metadata) ~= "table" then
		error("capture metadata response has no metadata object")
	end

	local placeId = tonumber(metadata.placeId)
	local placeVersion = tonumber(metadata.placeVersion)
	local recordingStartUtcTime = metadata.recordingStartUtcTime
	local recordingEndUtcTime = metadata.recordingEndUtcTime

	if placeId == nil or placeVersion == nil then
		error("capture metadata is missing placeId/placeVersion")
	end

	return placeId, placeVersion, recordingStartUtcTime, recordingEndUtcTime
end

function getMetadataForGuid(engineContextGuid, callback, callback2, p)
	local function fail(p2) -- 3 equivalent calls inferred from this helper
		if callback2 == nil then
			warn(p2)
		else
			callback2(p2)
		end
	end

	return (p or function(p2, p3)
		return HttpService:RequestInternal(p2):Start(p3)
	end)({
		Url = defineFastString,
		Method = "POST",
		Body = HttpService:JSONEncode({ engineContextGuid = engineContextGuid }),
		Headers = { ["Content-Type"] = "application/json", Accept = "application/json" }
	}, function(p2, p3): nil
		if p2 then
			if callback2 == nil then
				print(p3.Body)
				local metadata = HttpService:JSONDecode(p3.Body).metadata
				callback(tonumber(metadata.placeId), (tonumber(metadata.placeVersion)))
				return nil
			else
				local success, result, v, v2, v3 = pcall(LoadSlices.decodeCaptureMetadata, p3.Body)

				if success then
					local success2, result2 = pcall(callback, result, v, v2, v3)

					if not success2 then
						fail("Failed to process metadata for GUID " .. tostring(engineContextGuid) .. ": " .. tostring(result2)) -- inferred equivalent call
					end

					return nil
				end

				fail("Failed to decode metadata for GUID " .. tostring(engineContextGuid) .. ": " .. tostring(result)) -- inferred equivalent call
				return nil
			end
		else
			local v = "Failed to get metadata for GUID: " .. tostring(engineContextGuid) .. " Error: " .. tostring(p3 and p3.Status)

			if callback2 == nil then
				warn(v)

				for k, v2 in pairs(p3) do
					print(k, v2)
				end
			else
				fail(v) -- inferred equivalent call
			end

			return nil
		end
	end)
end

LoadSlices.getMetadataForGuid = getMetadataForGuid

local function reportCaptureLoadFailure(p, p2, callback) -- 8 equivalent calls inferred from this helper
	p.LoadingOverlay.Visible = false
	p.state.Loading = false
	warn(p2)

	if callback ~= nil then
		callback(p2)
	end
end

local function setLoading(p, p2) -- 7 equivalent calls inferred from this helper
	p.LoadingOverlay.Visible = p2
	p.state.Loading = p2
end

local function resetReplayState(p) -- 2 equivalent calls inferred from this helper
	p.minLoadedFrameNumber = 0
	p.maxLoadedFrameNumber = 0
	p.minLoadedEpoch = 0
	p.maxLoadedEpoch = 0
	p.minOverallEpoch = nil
	p.maxOverallEpoch = nil
	p.nextSliceToLoad = nil
	p.noncontiguousSliceToLoad = nil

	if FFlagExperienceStateReplayRecordedViewportEvent and p.resetRecordedScreenContext then
		p.resetRecordedScreenContext()
	end
end

local function prepareReplay(p, recordingsToPlayback, placeFileURLAsync, sourceType) -- 3 equivalent calls inferred from this helper
	setLoading(p, true) -- inferred equivalent call
	resetReplayState(p) -- inferred equivalent call
	p.recordingsToPlayback = recordingsToPlayback
	p.placeURL = placeFileURLAsync
	p.sourceType = sourceType
end

function LoadSlices.loadGUIDSlices(_, p, _, _)
	local metadataForGuid = getMetadataForGuid(p)
	print(metadataForGuid)
end

function LoadSlices:loadGUID(p, callback, callback2, callback3, p2, data)
	debugPrint("Loading slices for GUID: " .. tostring(p))
	local v

	if data and data.recordingService then
		v = data.recordingService
	else
		v = ExperienceStateRecordingService
	end

	local spawn

	if data and data.spawn then
		spawn = data.spawn
	else
		spawn = task.spawn
	end

	local setLoadedState

	if data and data.setLoadedState then
		setLoadedState = data.setLoadedState
	else
		setLoadedState = LoadSlices.SetLoadedState
	end

	local getMetadataForGuid2

	if data and data.getMetadataForGuid then
		getMetadataForGuid2 = data.getMetadataForGuid
	else
		getMetadataForGuid2 = getMetadataForGuid
	end

	local loadSlicesAfterFirst

	if data and data.loadSlicesAfterFirst then
		loadSlicesAfterFirst = data.loadSlicesAfterFirst
	else
		loadSlicesAfterFirst = LoadSlices.loadSlicesAfterFirst
	end

	getMetadataForGuid2(p, function(p3, p4, value, value2)
		debugPrint("Received metadata - PlaceId: " .. tostring(p3) .. " PlaceVersion: " .. tostring(p4))

		if callback ~= nil and (type(value) ~= "string" or type(value2) ~= "string") then
			error("capture metadata is missing recording timestamps")
		end

		local listCaptureURLsAsync = v:ListCaptureURLsAsync(
			p,
			(callback == nil or type(value) ~= "string") and "2024-12-10T00:20:14.556Z" or value,
			(callback == nil or type(value2) ~= "string") and "2026-12-18T00:25:59.412Z" or value2
		)
		local placeFileURLAsync = v:GetPlaceFileURLAsync(p4, p3)

		prepareReplay( -- inferred equivalent call
			self,
			listCaptureURLsAsync.urls,
			placeFileURLAsync,
			Enum.ExperienceStateRecordingLoadSourceType.S3Url
		)

		for k, v2 in self.recordingsToPlayback do
			debugPrint("Recording " .. tostring(k) .. " " .. v2)
		end

		spawn(function()
			local success, result = pcall(function()
				setLoadedState(
					self,
					(v:LoadPlaybackAsync(
						self.recordingsToPlayback[1],
						self.placeURL,
						Enum.ExperienceStateRecordingLoadMode.NewReplay,
						self.sourceType
					))
				)
				self.nextSliceToLoad = 2
				setLoading(self, false) -- inferred equivalent call

				if callback == nil then
					self.ControlButtons(self.PlayButton)
				else
					callback()
				end

				if #self.recordingsToPlayback == 1 and callback3 ~= nil then
					callback3()
				else
					spawn(function()
						loadSlicesAfterFirst(self, callback3, callback2, p2)
					end)
				end
			end)

			if not success then
				local v2 = "Failed to load initial slice because " .. tostring(result)
				self.LoadingLabel.Text = "Failed To Load Initial Slice, See Logs"

				if callback2 == nil then
					warn(v2)
				else
					reportCaptureLoadFailure(self, v2, callback2) -- inferred equivalent call
				end
			end
		end)
	end, callback2 ~= nil and function(p3)
		reportCaptureLoadFailure(self, p3, callback2) -- inferred equivalent call
	end or nil)
end

function LoadSlices.preloadAssets(p)
	local descendants = {}
	local v

	if p and p.roots then
		v = p.roots
	else
		v = { workspace, Players }
	end

	local v2

	if p and p.contentProvider then
		v2 = p.contentProvider
	else
		v2 = ContentProvider
	end

	for _, folder in v do
		for _, descendant in folder:GetDescendants() do
			if not (descendant:IsA("MeshPart") or descendant:IsA("ImageLabel") or descendant:IsA("ImageButton") or descendant:IsA("Decal") or descendant:IsA("Texture") or descendant:IsA("SpecialMesh") or descendant:IsA("Sound") or descendant:IsA("ParticleEmitter") or descendant:IsA("Beam")) then
				continue
			end

			table.insert(descendants, descendant)
		end
	end

	if #descendants > 0 then
		print("[PreloadAsync] preloading " .. tostring(#descendants) .. " asset instances")
		v2:PreloadAsync(descendants)
		print("[PreloadAsync] completed")
	end
end

function LoadSlices.loadFileForCapture(p, p2, callback, callback2, p3, data)
	local v

	if data and data.recordingService then
		v = data.recordingService
	else
		v = ExperienceStateRecordingService
	end

	local spawn = if data and data.spawn then data.spawn else task.spawn
	local setLoadedState

	if data and data.setLoadedState then
		setLoadedState = data.setLoadedState
	else
		setLoadedState = LoadSlices.SetLoadedState
	end

	local preloadAssets

	if data and data.preloadAssets then
		preloadAssets = data.preloadAssets
	else
		preloadAssets = LoadSlices.preloadAssets
	end

	prepareReplay(p, nil, nil, Enum.ExperienceStateRecordingLoadSourceType.File) -- inferred equivalent call

	if p3 == nil then
		reportCaptureLoadFailure(p, "FILE capture source is missing its exact slice count", callback2) -- inferred equivalent call
	elseif p3 <= 0 then
		reportCaptureLoadFailure( -- inferred equivalent call
			p,
			"FILE capture source has invalid slice count " .. tostring(p3) .. "; expected a positive integer",
			callback2
		)
	else
		local function finishCapture() -- 1 equivalent call inferred from this helper
			if defineFastFlag then
				preloadAssets()
			end

			setLoading(p, false) -- inferred equivalent call
			callback()
		end

		spawn(function()
			local v2 = "load local DMR"
			local success, result = pcall(function()
				local count = 0

				while count < p3 do
					local v3 = string.format("%s/slices/slice_%02d.dmct", p2, count)
					v2 = "load DMR slice " .. v3
					local v4

					if count == 0 then
						v4 = Enum.ExperienceStateRecordingLoadMode.NewReplay
					else
						v4 = Enum.ExperienceStateRecordingLoadMode.ContiguousSlice
					end

					local playbackAsync = v:LoadPlaybackAsync(v3, nil, v4, p.sourceType)

					v2 = "update loaded state for " .. v3
					setLoadedState(p, playbackAsync)
					count += 1
				end

				v2 = "finish local DMR capture load"
				finishCapture() -- inferred equivalent call
			end)

			if not success then
				reportCaptureLoadFailure(p, "Failed to " .. v2 .. " because " .. tostring(result), callback2) -- inferred equivalent call
			end
		end)
	end
end

function LoadSlices.loadRwsForCapture(p, p2, callback, callback2, data)
	local v

	if data and data.recordingService then
		v = data.recordingService
	else
		v = ExperienceStateRecordingService
	end

	local spawn = if data and data.spawn then data.spawn else task.spawn
	local setLoadedState

	if data and data.setLoadedState then
		setLoadedState = data.setLoadedState
	else
		setLoadedState = LoadSlices.SetLoadedState
	end

	local preloadAssets

	if data and data.preloadAssets then
		preloadAssets = data.preloadAssets
	else
		preloadAssets = LoadSlices.preloadAssets
	end

	local v2

	if data and data.rwsSourceType then
		v2 = data.rwsSourceType
	else
		v2 = Enum.ExperienceStateRecordingLoadSourceType.Rws
	end

	if p2 == "" then
		reportCaptureLoadFailure(p, "RWS capture source has an empty directory", callback2) -- inferred equivalent call
	else
		prepareReplay(p, { p2 }, nil, v2) -- inferred equivalent call
		spawn(function()
			local success, result = pcall(function()
				setLoadedState(
					p,
					(v:LoadPlaybackAsync(p2, nil, Enum.ExperienceStateRecordingLoadMode.NewReplay, p.sourceType))
				)

				if defineFastFlag then
					preloadAssets()
				end

				setLoading(p, false) -- inferred equivalent call
				callback()
			end)

			if not success then
				reportCaptureLoadFailure(p, "Failed to load local RWS capture because " .. tostring(result), callback2) -- inferred equivalent call
			end
		end)
	end
end

function LoadSlices.loadForCapture(p, p2, callback, callback2, callback3, p3)
	local ResolveReplaySource = require(script.Parent.ResolveReplaySource)
	local resolved = ResolveReplaySource.resolve(p2)

	if resolved.kind == "rws" then
		if FFlagExperienceStateReplaySourceClockPlayback then
			LoadSlices.loadRwsForCapture(p, resolved.dir, function()
				callback3()
				callback()
			end, callback2)
		else
			callback2("RWS capture source requires source-clock playback")
		end
	elseif resolved.kind == "file" then
		LoadSlices.loadFileForCapture(p, resolved.dir, function()
			callback3()
			callback()
		end, callback2, resolved.sliceCount)
	else
		LoadSlices.loadGUID(p, resolved.guid, function()
			if defineFastFlag then
				LoadSlices.preloadAssets()
			end

			callback()
		end, callback2, function()
			callback3()
		end, p3)
	end
end

function LoadSlices.experienceCallback(p)
	local localPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()

	if localPlayerTeleportData then
		if localPlayerTeleportData.directGuid then
			LoadSlices.loadGUID(p, localPlayerTeleportData.directGuid)
		else
			debugPrint("No direct GUID found in teleport data, falling back to loading slices")
			LoadSlices.loadSlices(p)
		end
	end
end

function LoadSlices:loadSlices()
	setLoading(self, true) -- inferred equivalent call
	resetReplayState(self) -- inferred equivalent call
	local localPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()
	self.recordingsToPlayback = { "/path/to/default/file" }

	self.sourceType = Enum.ExperienceStateRecordingLoadSourceType.File

	if localPlayerTeleportData then
		self.recordingsToPlayback = localPlayerTeleportData.captureURLs

		if localPlayerTeleportData.startTime then
			self.minOverallEpoch = localPlayerTeleportData.startTime.UnixTimestampMillis
		end

		if localPlayerTeleportData.endTime then
			self.maxOverallEpoch = localPlayerTeleportData.endTime.UnixTimestampMillis
		end

		self.sourceType = Enum.ExperienceStateRecordingLoadSourceType:FromValue(localPlayerTeleportData.sourceType)
		self.placeURL = localPlayerTeleportData.placeURL
	end

	for k, v in self.recordingsToPlayback do
		debugPrint("Recording " .. tostring(k) .. " " .. v)
	end

	task.spawn(function()
		local success, result = pcall(function()
			local playbackAsync = ExperienceStateRecordingService:LoadPlaybackAsync(
				self.recordingsToPlayback[1],
				self.placeURL,
				Enum.ExperienceStateRecordingLoadMode.NewReplay,
				self.sourceType
			)

			LoadSlices.SetLoadedState(self, playbackAsync)
			self.nextSliceToLoad = 2
			setLoading(self, false) -- inferred equivalent call
			self.ControlButtons(self.PlayButton)

			task.spawn(LoadSlices.loadSlicesAfterFirst, self)
		end)

		if not success then
			self.LoadingLabel.Text = "Failed To Load Initial Slice, See Logs"
			warn("Failed to load initial slice because " .. tostring(result))
		end
	end)
end

function LoadSlices:loadSlicesAfterFirst(callback, callback2, callback3, data)
	local v

	if data and data.recordingService then
		v = data.recordingService
	else
		v = ExperienceStateRecordingService
	end

	local wait

	if data and data.wait then
		wait = data.wait
	else
		wait = task.wait
	end

	local setLoadedState

	if data and data.setLoadedState then
		setLoadedState = data.setLoadedState
	else
		setLoadedState = LoadSlices.SetLoadedState
	end

	local success, result = pcall(function()
		local count = 0

		while true do
			wait(1)

			if callback ~= nil and self.nextSliceToLoad > #self.recordingsToPlayback then
				break
			end

			if self.noncontiguousSliceToLoad == nil then
				if self.nextSliceToLoad <= #self.recordingsToPlayback and count >= 4 then
					local v2 = self.recordingsToPlayback[self.nextSliceToLoad]
					debugPrint("loading contiguous " .. tostring(self.nextSliceToLoad) .. " url " .. v2)

					setLoadedState(
						self,
						(v:LoadPlaybackAsync(
							v2,
							nil,
							Enum.ExperienceStateRecordingLoadMode.ContiguousSlice,
							self.sourceType
						))
					)

					self.nextSliceToLoad += 1

					if callback3 ~= nil then
						callback3()
					end

					count = 0
				else
					count += 1
				end
			else
				local v2 = self.recordingsToPlayback[self.noncontiguousSliceToLoad]
				debugPrint("loading noncontiguous " .. tostring(self.noncontiguousSliceToLoad) .. " url " .. v2)

				setLoadedState(
					self,
					(v:LoadPlaybackAsync(
						v2,
						nil,
						Enum.ExperienceStateRecordingLoadMode.NoncontiguousSlice,
						self.sourceType
					))
				)

				v:SetPlaybackPercentage((self.playbackSecondToFetch - self.replayToLoadedStartSeconds) / self.loadedLengthSeconds)
				setLoading(self, false) -- inferred equivalent call
				self.nextSliceToLoad = self.noncontiguousSliceToLoad + 1
				self.noncontiguousSliceToLoad = nil
				count = 0
			end
		end

		callback()
	end)

	if not success then
		local v2 = "Failed to load later slice because " .. tostring(result)
		self.LoadingLabel.Text = "Failed To Load Later Slice, See Logs"

		if callback2 == nil then
			warn(v2)
		else
			reportCaptureLoadFailure(self, v2, callback2) -- inferred equivalent call
		end
	end
end

function LoadSlices:loadNoncontiguousSlice(p)
	if self.noncontiguousSliceToLoad ~= nil then
		warn("skipping non-contiguous slice load as still waiting for last jump")
	end

	self.LoadingOverlay.Visible = true
	self.state.Loading = true

	local playbackSecondToFetch = p * self.overallLengthSeconds
	local v = math.floor(playbackSecondToFetch / 60)
	self.noncontiguousSliceToLoad = math.min(v + 1, #self.recordingsToPlayback)
	self.playbackSecondToFetch = playbackSecondToFetch
	debugPrint("percentOverallLength " .. tostring(p) .. " playbackSecondToFetch " .. tostring(playbackSecondToFetch) .. " playbackMinuteToFetch " .. tostring(v) .. " nextSliceToLoad " .. tostring(self.nextSliceToLoad))
end

return LoadSlices
