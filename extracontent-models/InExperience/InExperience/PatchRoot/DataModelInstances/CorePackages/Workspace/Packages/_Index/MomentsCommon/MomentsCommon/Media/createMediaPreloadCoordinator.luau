local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local parent = MomentsCommon.Parent

local Signals = require(parent.Signals)

require(MomentsCommon.Media.MediaTypes)
require(MomentsCommon.Media.Preload.selectPreloadPolicy)
require(MomentsCommon.Media.Telemetry.mediaTelemetry)
local createMomentMediaController = require(MomentsCommon.Media.createMomentMediaController)
local defaultMediaNodeRegistry = require(MomentsCommon.Media.defaultMediaNodeRegistry)
require(MomentsCommon.Media.mediaNodeRegistry)
local GetFFlagMomentsRenderPostAssets = require(MomentsCommon.Flags.GetFFlagMomentsRenderPostAssets)

local createSignal = Signals.createSignal
local createEffect = Signals.createEffect

local function indexInWindow(k: number, activeIndex: number, p): boolean -- 2 equivalent calls inferred from this helper
	return activeIndex - p.back <= k and k <= activeIndex + p.forward
end

local function createMediaPreloadCoordinator(data, data2, p, audioDeviceOutput, services, options)
	local v = options or {}
	local fFlagMomentsRenderPostAssets = GetFFlagMomentsRenderPostAssets()
	local now = services.now or os.clock

	local registry = v.registry or defaultMediaNodeRegistry()

	local createController = v.createController or function(p2)
		return createMomentMediaController(p2, {
			services = services,
			audioDeviceOutput = audioDeviceOutput,
			registry = registry,
			parent = v.parent,
			masterVolume = v.masterVolume
		})
	end

	local v2 = {}

	local v3 = nil

	local v4 = nil
	local flag = false

	local signal, v5 = createSignal({})

	local function publishControllerMap() -- 1 equivalent call inferred from this helper
		local controllers = {}

		for k, v6 in v2 do
			controllers[k] = v6.controller
		end

		v5(controllers)
	end

	local function scheduleDecodeRetry(p2: string, state)
		if state.retryScheduled or state.decodeRetries >= data2.maxDecodeRetries then
			return
		end

		state.retryScheduled = true
		task.delay(data2.decodeRetryDelayMs / 1000, function()
			state.retryScheduled = false

			if flag or v2[p2] ~= state or v4 ~= p2 or not state.decoded then
				return
			end

			if not data.getPlaybackActive(false) then
				return
			end

			local readiness = state.controller.getState(false).readiness

			if readiness == "Ready" or readiness == "Failed" then
				return
			end

			state.decodeRetries += 1

			state.controller.releaseDecoder()
			state.controller.decode()
			scheduleDecodeRetry(p2, state)
		end)
	end

	local getUserMuted = v.getUserMuted

	local function applyUserMute(p2, getUserMuted2, momentId: string?) -- 1 equivalent call inferred from this helper
		local v6

		if momentId ~= nil then
			v6 = v2[momentId]
		end

		if v6 == nil then
			return
		end

		local userMuted = getUserMuted2(p2)

		if v6.userMuted ~= userMuted then
			v6.controller.audio.setMasterMuted(userMuted)
			v6.userMuted = userMuted
		end
	end

	local function reconcile(p2)
		local items = data.getItems(p2)
		local activeIndex = data.getActiveIndex(p2)
		local playbackActive = data.getPlaybackActive(p2)
		local canAutoPlay = data.getCanAutoPlay(p2)
		local item = items[activeIndex]
		local momentId

		if item ~= nil then
			momentId = item.momentId
		end

		v4 = momentId

		local momentIdSet = {}

		local values = {}
		local momentIdSet2 = {}

		for k, resolved in items do
			if not indexInWindow(k, activeIndex, data2.downloadWindow) then -- inferred equivalent call
				continue
			end

			resolved = fFlagMomentsRenderPostAssets and resolved.resolve ~= nil and resolved.resolve(p2) or resolved

			momentIdSet[resolved.momentId] = true
			values[resolved.momentId] = resolved

			if indexInWindow(k, activeIndex, data2.decodeWindow) then -- inferred equivalent call
				momentIdSet2[resolved.momentId] = true
			end
		end

		local flag2 = false

		for k, v6 in v2 do
			local v7 = values[k]

			if not (not momentIdSet[k] or fFlagMomentsRenderPostAssets and v7 ~= nil and v6.sourceKey ~= v7.sourceKey) then
				continue
			end

			if v3 == k then
				v3 = nil
			end

			v6.controller.dispose()
			v2[k] = nil
			flag2 = true
		end

		for k in momentIdSet do
			if v2[k] ~= nil then
				continue
			end

			local controller = createController(values[k])
			local v6 = {
				controller = controller,
				sourceKey = 0,
				active = nil,
				userMuted = nil,
				decoded = false,
				recordedTtff = false,
				decodeStartedAt = nil,
				decodeRetries = 0,
				retryScheduled = false
			}
			local sourceKey

			if fFlagMomentsRenderPostAssets then
				sourceKey = values[k].sourceKey
			end

			v6.sourceKey = sourceKey

			v2[k] = v6

			task.spawn(function()
				if flag or v2[k] ~= v6 then
					return
				end

				controller.download()

				if not flag and v2[k] == v6 then
					local v7 = k
					local v8 = v6

					if not v8.retryScheduled then
						if v8.decodeRetries >= data2.maxDecodeRetries then
							return
						end

						v8.retryScheduled = true
						task.delay(data2.decodeRetryDelayMs / 1000, function()
							v8.retryScheduled = false

							if flag or v2[v7] ~= v8 or v4 ~= v7 or not v8.decoded then
								return
							end

							if not data.getPlaybackActive(false) then
								return
							end

							local readiness = v8.controller.getState(false).readiness

							if readiness == "Ready" or readiness == "Failed" then
								return
							end

							v8.decodeRetries += 1

							v8.controller.releaseDecoder()
							v8.controller.decode()
							scheduleDecodeRetry(v7, v8)
						end)
					end
				end
			end)
			flag2 = true
		end

		if flag2 then
			publishControllerMap() -- inferred equivalent call
		end

		for k, v6 in v2 do
			local v7 = momentIdSet2[k] == true

			if v7 and not v6.decoded then
				v6.decodeStartedAt = now()
				v6.controller.decode()
				v6.decoded = true
			elseif not v7 and v6.decoded then
				v6.controller.releaseDecoder()
				v6.decoded = false
			end
		end

		for k, v6 in v2 do
			local active = k == momentId

			if v6.active == active then
				continue
			end

			v6.controller.setActive(active)
			v6.active = active

			if getUserMuted ~= nil then
				v6.userMuted = nil
			end
		end

		if getUserMuted ~= nil then
			applyUserMute(p2, getUserMuted, momentId) -- inferred equivalent call
		end

		local v6

		if momentId ~= nil then
			v6 = v2[momentId]
		end

		local v7

		if v6 == nil then
			v7 = false
		else
			v7 = v6.controller.getState(p2).readiness == "Ready"
		end

		if v3 ~= nil and v3 ~= momentId then
			if v2[v3] ~= nil then
				v2[v3].controller.pause()
			end

			v3 = nil
		end

		local v8

		if v6 == nil then
			v8 = false
		else
			v8 = v6.controller.getState(p2).isPlaying
		end

		if v8 then
			v3 = momentId
		end

		if playbackActive and v6 ~= nil and v7 then
			if canAutoPlay and v3 ~= momentId then
				if v3 ~= nil and v2[v3] ~= nil then
					v2[v3].controller.pause()
				end

				v3 = momentId
				v6.controller.play()

				if not v6.recordedTtff then
					v6.recordedTtff = true
					local decodeStartedAt = v6.decodeStartedAt

					if decodeStartedAt ~= nil and momentId ~= nil then
						p.recordTimeToFirstFrame({
							momentId = momentId,
							durationSeconds = now() - decodeStartedAt
						})
					end
				end
			end
		elseif v3 ~= nil then
			if v2[v3] ~= nil then
				v2[v3].controller.pause()
			end

			v3 = nil
		end
	end

	local effect = createEffect(function(p2)
		if flag then
			return
		end

		reconcile(p2)
	end)

	return {
		getControllerFor = function(p2: string)
			local v6 = v2[p2]
			return if v6 ~= nil then v6.controller else nil
		end,
		getControllerMap = signal,
		dispose = function()
			if flag then
				return
			end

			flag = true
			effect()

			for _, v6 in v2 do
				v6.controller.dispose()
			end

			table.clear(v2)
			v3 = nil
			v5({})
		end
	}
end

return createMediaPreloadCoordinator
