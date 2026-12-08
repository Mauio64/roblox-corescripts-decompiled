local CorePackages = game:GetService("CorePackages")

local CircularBuffer = require(script.Parent.Parent.Parent.CircularBuffer)
local Signal = require(script.Parent.Parent.Parent.Signal)
local VoiceDebugFieldMeta = require(script.Parent.VoiceDebugFieldMeta)
local VoiceDebugSource = require(script.Parent.VoiceDebugSource)

local VoiceChatService = game:GetService("VoiceChatService")

local fVariable = tonumber(settings():GetFVariable("NewDevConsoleMaxGraphCount")) or 60

local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local default = CrossExperienceVoice.CrossExperienceVoiceManager.default

local InExperience = VoiceDebugSource.InExperience
local Party = VoiceDebugSource.Party

local GetFFlagVoiceDebugConsoleV2 = require(script.Parent.GetFFlagVoiceDebugConsoleV2)

local function parseCodecFromSdp(sdpPublishOffer: string?) -- 2 equivalent calls inferred from this helper
	if not sdpPublishOffer or sdpPublishOffer == "" then
		return nil
	end

	local _, v, v2, v3 = string.match(sdpPublishOffer, "a=rtpmap:(%d+) (%a+)/(%d+)/(%d+)")

	if v and v2 and v3 then
		return string.format("%s/%s/%s", v, v2, v3)
	end

	return nil
end

local function computeBitrateKbps(incomingBytes: number?, bytes: number?, value: number?) -- 1 equivalent call inferred from this helper
	if type(incomingBytes) ~= "number" or type(bytes) ~= "number" or type(value) ~= "number" or value <= 0 then
		return nil
	end

	if incomingBytes < bytes then
		return nil
	end

	return (incomingBytes - bytes) * 8 / value / 1000
end

local function computeIntervalBitrateKbps(value: number?, value2: number?) -- 4 equivalent calls inferred from this helper
	if type(value) == "number" and type(value2) == "number" and not (value2 <= 0) then
		return value * 8 / value2 / 1000
	end

	return nil
end

local function computeSubscriptionBitrates(subscriptions, items, value: number?)
	local audioSsrcSet = {}

	for _, item in subscriptions do
		local audioSsrc = item.audioSsrc

		if not (type(audioSsrc) == "number" and audioSsrc == audioSsrc and audioSsrc % 1 == 0) then
			continue
		end

		audioSsrcSet[audioSsrc] = true
		local item2 = items[audioSsrc]
		local v = item2 ~= nil and item2.userId == item.userId

		item.incomingBitrateKbps = computeBitrateKbps(item.incomingBytes, v and item2.bytes or nil, value) -- inferred equivalent call
		items[audioSsrc] = { userId = item.userId, bytes = item.incomingBytes }
	end

	for k in items do
		if not audioSsrcSet[k] then
			items[k] = nil
		end
	end
end

local function countActiveIncomingStreams(subscriptions)
	local count = 0

	for _, item in subscriptions do
		if type(item.incomingBitrateKbps) == "number" and item.incomingBitrateKbps > 0 then
			count += 1
		end
	end

	return count
end

local function computeLossPercent(incomingPackets: number?, incomingPacketsLost: number?) -- 2 equivalent calls inferred from this helper
	if type(incomingPackets) ~= "number" or type(incomingPacketsLost) ~= "number" then
		return nil
	end

	local v = incomingPackets + incomingPacketsLost

	if v <= 0 then
		return nil
	end

	return incomingPacketsLost / v * 100
end

local function computeOutgoingLossPercent(outgoingPackets: number?, outgoingPacketsLost: number?) -- 2 equivalent calls inferred from this helper
	if type(outgoingPackets) == "number" and type(outgoingPacketsLost) == "number" and not (outgoingPackets <= 0) then
		return (math.min(outgoingPacketsLost / outgoingPackets * 100, 100))
	end

	return nil
end

local function computeIntervalJitterBufferDelayMs(jitterBufferDelayMs: number?, jitterBufferEmittedCount: number?) -- 2 equivalent calls inferred from this helper
	if
		type(jitterBufferDelayMs) == "number"
		and type(jitterBufferEmittedCount) == "number"
		and not (jitterBufferEmittedCount <= 0)
	then
		return jitterBufferDelayMs * 1000 / jitterBufferEmittedCount
	end

	return nil
end

local function nativeSecondsToWallClockSeconds(timestampSeconds: number, p: number, p2: number) -- 1 equivalent call inferred from this helper
	return p2 + (timestampSeconds - p)
end

local function formatWallClockTime(p: number) -- 1 equivalent call inferred from this helper
	return (os.date("%H:%M:%S", p))
end

local function decorateOperationEntries(list, nativeNowSeconds: number, now: number)
	local result = table.create(#list)

	for k, item in list do
		local timestampText

		if item.timestampSeconds then
			timestampText = formatWallClockTime(nativeSecondsToWallClockSeconds( -- inferred equivalent call
				item.timestampSeconds,
				nativeNowSeconds,
				now
			))
		end

		result[k] = {
			name = item.name,
			operationType = item.operationType,
			timestampSeconds = item.timestampSeconds,
			timestampText = timestampText
		}
	end

	return result
end

local function decorateRemoteOperationsPayload(data)
	local now = os.time()
	local nativeNowSeconds = data.nativeNowSeconds or 0
	return {
		sent = decorateOperationEntries(data.sent or {}, nativeNowSeconds, now),
		received = decorateOperationEntries(data.received or {}, nativeNowSeconds, now),
		operations = decorateOperationEntries(data.operations or {}, nativeNowSeconds, now),
		nativeNowSeconds = data.nativeNowSeconds,
		sentCaptureEnabled = data.sentCaptureEnabled == true,
		receivedCaptureEnabled = data.receivedCaptureEnabled == true,
		opQueueCaptureEnabled = data.opQueueCaptureEnabled == true
	}
end

local VoiceDebugData = {}
VoiceDebugData.__index = VoiceDebugData
VoiceDebugData.PARTY_STATS_POLL_INTERVAL_SECONDS = 30

function VoiceDebugData.new()
	local v = {}
	setmetatable(v, VoiceDebugData)

	v._statsUpdated = Signal.new()
	v._statsData = {}
	v._series = {}
	v._connectivityData = {}
	v._subscriptionsData = {}
	v._remoteOperationsData = {}
	v._prevSubscriptionBytesBySsrc = {}
	v._isRunning = false

	v._statsListenerConnection = nil

	v._source = InExperience
	v._partyStatsData = {}
	v._partySeries = {}
	v._partyConnectivityData = {}
	v._partySubscriptionsData = {}
	v._partyRemoteOperationsData = {}
	v._isPartyActive = false
	v._partyPollTask = nil
	v._partyPollGeneration = 0
	v._prevPartySubscriptionBytesBySsrc = {}

	v._prevBytesClock = nil

	return v
end

function VoiceDebugData:Signal()
	return self._statsUpdated
end

function VoiceDebugData:getCurrentData()
	if self._source == Party then
		return self._partyStatsData
	end

	return self._statsData
end

function VoiceDebugData:getSeries()
	if self._source == Party then
		return self._partySeries
	end

	return self._series
end

function VoiceDebugData:getSeriesSnapshot()
	local seriesSnapshot = {}

	for k, v in self:getSeries() do
		seriesSnapshot[k] = { max = v.max, min = v.min, dataSet = v.dataSet:clone() }
	end

	return seriesSnapshot
end

function VoiceDebugData:isRunning()
	return self._isRunning
end

function VoiceDebugData:getConnectivity()
	if self._source == Party then
		return self._partyConnectivityData
	end

	return self._connectivityData
end

function VoiceDebugData:getSource()
	return self._source
end

function VoiceDebugData:isPartyVoiceActive()
	return self._isPartyActive
end

function VoiceDebugData:setSource(source: string)
	if self._source == source then
		return
	end

	self._source = source
	self._statsUpdated:Fire(self:getCurrentData())
end

function VoiceDebugData:getSubscriptions()
	if self._source == Party then
		return self._partySubscriptionsData.subscriptions or {}
	end

	return self._subscriptionsData.subscriptions or {}
end

function VoiceDebugData:getRemoteOperations()
	if self._source == Party then
		return self._partyRemoteOperationsData
	end

	return self._remoteOperationsData
end

function VoiceDebugData:_updateSeriesValueInto(p, p2: string, min: number, time: number)
	if p[p2] then
		local v = p[p2]
		local v2 = v.max
		local v3 = v.min

		local push_back = v.dataSet:push_back({ value = min, time = time })

		if push_back and (v2 == push_back.value or v3 == push_back.value) then
			local iterator = v.dataSet:iterator()
			local v4 = iterator:next()
			local v5 = v4 and v4.value
			local v6 = if v4 then v4.value else v4

			while v4 do
				v5 = v4.value < v5 and v5 or v4.value
				v6 = v6 < v4.value and v6 or v4.value
				v4 = iterator:next()
			end

			if v2 == push_back.value then
				v2 = v5
			end

			if v3 == push_back.value then
				v3 = v6
			end
		end

		v.max = v2 < min and min or v2
		min = v3 < min and v3 or min
		v.min = min
	else
		local dataSet = CircularBuffer.new(fVariable)
		dataSet:push_back({ value = min, time = time })

		p[p2] = { max = min, min = min, dataSet = dataSet }
	end
end

function VoiceDebugData:_updateSeriesValue(p: string, p2: number, p3: number)
	self:_updateSeriesValueInto(self._series, p, p2, p3)
end

function VoiceDebugData:start()
	if VoiceChatService and not self._statsListenerConnection then
		self._statsListenerConnection = VoiceChatService.VoiceChatStatsCollected:Connect(function()
			self._statsData = VoiceChatService:lastVoiceChatStats()

			self._connectivityData = VoiceChatService:lastVoiceChatConnectivity()
			self._subscriptionsData = VoiceChatService:lastVoiceChatSubscriptions() or {}
			local v = VoiceChatService:lastVoiceChatRemoteOperations() or {}

			local now = os.time()

			if GetFFlagVoiceDebugConsoleV2() then
				if v.nativeNowSeconds then
					self._remoteOperationsData = decorateRemoteOperationsPayload(v)
				else
					self._remoteOperationsData = {}
				end

				local now2 = os.clock()
				local prevBytesClock = self._prevBytesClock

				if prevBytesClock and now2 - prevBytesClock > 180 then
					self._series = {}
					self._prevSubscriptionBytesBySsrc = {}
					prevBytesClock = nil
				end

				local v2

				if prevBytesClock then
					v2 = now2 - prevBytesClock
				end

				local statsData = self._statsData
				statsData.incomingBitrateKbps = computeIntervalBitrateKbps(self._statsData.incomingBytes, v2) -- inferred equivalent call
				local _statsData = self._statsData
				_statsData.outgoingBitrateKbps = computeIntervalBitrateKbps(self._statsData.outgoingBytes, v2) -- inferred equivalent call
				self._prevBytesClock = now2

				local statsData2 = self._statsData
				statsData2.outgoingCodec = parseCodecFromSdp(self._connectivityData.sdpPublishOffer) -- inferred equivalent call

				local statsData3 = self._statsData
				statsData3.incomingLossPercent = computeLossPercent( -- inferred equivalent call
					self._statsData.incomingPackets,
					self._statsData.incomingPacketsLost
				)
				local statsData4 = self._statsData
				statsData4.outgoingLossPercent = computeOutgoingLossPercent( -- inferred equivalent call
					self._statsData.outgoingPackets,
					self._statsData.outgoingPacketsLost
				)

				local statsData5 = self._statsData
				statsData5.jitterBufferDelayMs = computeIntervalJitterBufferDelayMs( -- inferred equivalent call
					self._statsData.jitterBufferDelayMs,
					self._statsData.jitterBufferEmittedCount
				)

				computeSubscriptionBitrates(
					self._subscriptionsData.subscriptions or {},
					self._prevSubscriptionBytesBySsrc,
					v2
				)

				if v2 then
					self._statsData.incomingStreams = countActiveIncomingStreams(self._subscriptionsData.subscriptions or {})
				end
			end

			for k, v2 in self._statsData do
				local v3 = VoiceDebugFieldMeta[k]

				if v3 and v3.plottable and type(v2) == "number" then
					self:_updateSeriesValue(k, v2, now)
				end
			end

			if self._source == InExperience then
				self._statsUpdated:Fire(self._statsData)
			end
		end)
		self._isRunning = true

		if GetFFlagVoiceDebugConsoleV2() then
			self:_startPartyPipeline()
		end
	end
end

function VoiceDebugData:_correctPartyJitterBufferDelay()
	local partyStatsData = self._partyStatsData
	partyStatsData.jitterBufferDelayMs = computeIntervalJitterBufferDelayMs( -- inferred equivalent call
		self._partyStatsData.jitterBufferDelayMs,
		self._partyStatsData.jitterBufferEmittedCount
	)
end

function VoiceDebugData:_correctPartyAggregateStats(value: number?)
	if not GetFFlagVoiceDebugConsoleV2() then
		return
	end

	local partyStatsData = self._partyStatsData
	partyStatsData.incomingBitrateKbps = computeIntervalBitrateKbps(self._partyStatsData.incomingBytes, value) -- inferred equivalent call
	local _partyStatsData = self._partyStatsData
	_partyStatsData.outgoingBitrateKbps = computeIntervalBitrateKbps(self._partyStatsData.outgoingBytes, value) -- inferred equivalent call

	local partyStatsData2 = self._partyStatsData
	partyStatsData2.outgoingCodec = parseCodecFromSdp(self._partyConnectivityData.sdpPublishOffer) -- inferred equivalent call

	local partyStatsData3 = self._partyStatsData
	partyStatsData3.incomingLossPercent = computeLossPercent( -- inferred equivalent call
		self._partyStatsData.incomingPackets,
		self._partyStatsData.incomingPacketsLost
	)
	local partyStatsData4 = self._partyStatsData
	partyStatsData4.outgoingLossPercent = computeOutgoingLossPercent( -- inferred equivalent call
		self._partyStatsData.outgoingPackets,
		self._partyStatsData.outgoingPacketsLost
	)
end

function VoiceDebugData:_clearPartyDataOnDisconnect()
	self._partyStatsData = {}
	self._partyConnectivityData = {}
	self._partyRemoteOperationsData = {}
	self._partySubscriptionsData = {}
	self._partySeries = {}
	self._prevPartySubscriptionBytesBySsrc = {}

	if self._source == Party then
		self._statsUpdated:Fire(self._partyStatsData)
	end
end

function VoiceDebugData:_startPartyPipeline()
	if self._partyPollTask then
		return
	end

	self._partyPollGeneration += 1
	local partyPollGeneration = self._partyPollGeneration

	self._partyPollTask = task.spawn(function()
		local v = nil

		while self._isRunning and partyPollGeneration == self._partyPollGeneration do
			local success, result = pcall(function(): boolean
				local v2, v3

				if game:GetEngineFeature("CEVGetBackgroundState") then
					v2, v3 = default:getIsBackgroundDMActive():await()
				else
					v2 = false
					v3 = false
				end

				if not self._isRunning or partyPollGeneration ~= self._partyPollGeneration then
					return true
				end

				local isPartyActive = self._isPartyActive
				self._isPartyActive = v2 and v3 == true

				if isPartyActive and not self._isPartyActive then
					self:_clearPartyDataOnDisconnect()
					v = nil
				end

				local now = os.clock()

				if not self._isPartyActive or v and not (now - v >= 30) then
					return false
				end

				local v4, v5 = default:getPartyVoiceDebugStats():await()

				if not self._isRunning or partyPollGeneration ~= self._partyPollGeneration then
					return true
				end

				if not (v4 and v5) then
					return false
				end

				local now2 = os.clock()
				local v6

				if v then
					v6 = now2 - v or nil
				end

				v = now2
				self._partyStatsData = v5.stats or {}
				self._partyConnectivityData = v5.connectivity or {}
				self._partySubscriptionsData = v5.subscriptions or {}
				local remoteOperations = v5.remoteOperations or {}
				self._partyRemoteOperationsData = remoteOperations.nativeNowSeconds
					and decorateRemoteOperationsPayload(remoteOperations)
					or {}
				self:_correctPartyJitterBufferDelay()
				self:_correctPartyAggregateStats(v6)
				computeSubscriptionBitrates(
					self._partySubscriptionsData.subscriptions or {},
					self._prevPartySubscriptionBytesBySsrc,
					v6
				)

				if v6 then
					self._partyStatsData.incomingStreams = countActiveIncomingStreams(self._partySubscriptionsData.subscriptions or {})
				end

				local now3 = os.time()

				for k, v7 in self._partyStatsData do
					local v8 = VoiceDebugFieldMeta[k]

					if v8 and v8.plottable and type(v7) == "number" then
						self:_updateSeriesValueInto(self._partySeries, k, v7, now3)
					end
				end

				if self._source == Party then
					self._statsUpdated:Fire(self._partyStatsData)
				end

				return false
			end)

			if success then
				if result then
					break
				end
			else
				warn(string.format(
					"VoiceDebugData: party poll tick failed, continuing next interval: %s",
					(tostring(result))
				))
			end

			task.wait(1)
		end
	end)
end

function VoiceDebugData:pausePartyPoll()
	self._partyPollTask = nil
	self._partyPollGeneration += 1
	self._prevPartySubscriptionBytesBySsrc = {}
end

function VoiceDebugData:resumePartyPoll()
	if self._isRunning and GetFFlagVoiceDebugConsoleV2() then
		self:_startPartyPipeline()
	end
end

function VoiceDebugData:stop()
	self._isRunning = false

	if self._statsListenerConnection then
		self._statsListenerConnection:Disconnect()
		self._statsListenerConnection = nil
	end

	self._partyPollTask = nil
	self._partyPollGeneration += 1

	self._prevBytesClock = nil
	self._prevSubscriptionBytesBySsrc = {}
	self._prevPartySubscriptionBytesBySsrc = {}
end

VoiceDebugData._parseCodecFromSdp = parseCodecFromSdp
VoiceDebugData._computeBitrateKbps = computeBitrateKbps
VoiceDebugData._computeIntervalBitrateKbps = computeIntervalBitrateKbps
VoiceDebugData._computeLossPercent = computeLossPercent
VoiceDebugData._computeOutgoingLossPercent = computeOutgoingLossPercent
VoiceDebugData._computeIntervalJitterBufferDelayMs = computeIntervalJitterBufferDelayMs
VoiceDebugData._computeSubscriptionBitrates = computeSubscriptionBitrates
VoiceDebugData._countActiveIncomingStreams = countActiveIncomingStreams
VoiceDebugData._nativeSecondsToWallClockSeconds = nativeSecondsToWallClockSeconds
VoiceDebugData._formatWallClockTime = formatWallClockTime
VoiceDebugData._decorateOperationEntries = decorateOperationEntries
VoiceDebugData._decorateRemoteOperationsPayload = decorateRemoteOperationsPayload

return VoiceDebugData
