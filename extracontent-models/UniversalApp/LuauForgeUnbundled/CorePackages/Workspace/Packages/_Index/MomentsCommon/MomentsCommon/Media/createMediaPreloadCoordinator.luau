local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/MomentsCommon/Signals")

require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Media/MediaTypes")
require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Media/Preload/selectPreloadPolicy")
require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Media/Telemetry/mediaTelemetry")
local createMomentMediaController = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Media/createMomentMediaController")
local defaultMediaNodeRegistry = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Media/defaultMediaNodeRegistry")
require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Media/mediaNodeRegistry")
local GetFFlagMomentsRenderPostAssets = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCommon/MomentsCommon/Flags/GetFFlagMomentsRenderPostAssets")

local createSignal = Signals.createSignal
local createEffect = Signals.createEffect

local function indexInWindow(p2, p3, p4): boolean
	return p3 - p4.back <= p2 and p2 <= p3 + p4.forward
end

local function createMediaPreloadCoordinator(data, data2, p2, p3, p4, options)
	local v5 = options or {}
	local v6 = GetFFlagMomentsRenderPostAssets()
	local now = p4.now or os.clock

	local registry = v5.registry or defaultMediaNodeRegistry()

	local createController = v5.createController or function(p5)
		return createMomentMediaController(p5, {
			services = p4,
			audioDeviceOutput = p3,
			registry = registry,
			parent = v5.parent,
			masterVolume = v5.masterVolume
		})
	end

	local v7 = {}

	local v8 = nil

	local v9 = nil
	local flag = false

	local signal, v10 = createSignal({})

	local function publishControllerMap()
		local controllers = {}

		for k, v11 in v7 do
			controllers[k] = v11.controller
		end

		v10(controllers)
	end

	local function scheduleDecodeRetry(p5, state)
		if state.retryScheduled or state.decodeRetries >= data2.maxDecodeRetries then
			return
		end

		state.retryScheduled = true
		task.delay(data2.decodeRetryDelayMs / 1000, function()
			state.retryScheduled = false

			if flag or v7[p5] ~= state or v9 ~= p5 or not state.decoded then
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
			scheduleDecodeRetry(p5, state)
		end)
	end

	local getUserMuted = v5.getUserMuted

	local function applyUserMute(p5, callback, p6)
		local v11 = if p6 ~= nil then v7[p6] else nil

		if v11 == nil then
			return
		end

		local v12 = callback(p5)

		if v11.userMuted ~= v12 then
			v11.controller.audio.setMasterMuted(v12)
			v11.userMuted = v12
		end
	end

	local function reconcile(p5)
		local items = data.getItems(p5)
		local activeIndex = data.getActiveIndex(p5)
		local playbackActive = data.getPlaybackActive(p5)
		local canAutoPlay = data.getCanAutoPlay(p5)
		local item = items[activeIndex]
		local momentId = if item ~= nil then item.momentId else nil
		v9 = momentId

		local momentIdSet = {}

		local values = {}
		local momentIdSet2 = {}

		for k, resolved in items do
			local downloadWindow = data2.downloadWindow
			local v11 = activeIndex - downloadWindow.back <= k and k <= activeIndex + downloadWindow.forward

			if not v11 then
				continue
			end

			resolved = v6 and resolved.resolve ~= nil and resolved.resolve(p5) or resolved

			momentIdSet[resolved.momentId] = true
			values[resolved.momentId] = resolved
			local decodeWindow = data2.decodeWindow
			local v12 = activeIndex - decodeWindow.back <= k and k <= activeIndex + decodeWindow.forward

			if v12 then
				momentIdSet2[resolved.momentId] = true
			end
		end

		local flag2 = false

		for k, v11 in v7 do
			local v12 = values[k]

			if not (not momentIdSet[k] or v6 and v12 ~= nil and v11.sourceKey ~= v12.sourceKey) then
				continue
			end

			if v8 == k then
				v8 = nil
			end

			v11.controller.dispose()
			v7[k] = nil
			flag2 = true
		end

		for k in momentIdSet do
			if v7[k] ~= nil then
				continue
			end

			local controller = createController(values[k])
			local v11 = {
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

			local v12 = if v6 then values[k].sourceKey else nil
			v11.sourceKey = v12

			v7[k] = v11

			task.spawn(function()
				if flag or v7[k] ~= v11 then
					return
				end

				controller.download()

				if not flag and v7[k] == v11 then
					local v13 = k
					local v14 = v11

					if not v14.retryScheduled then
						if v14.decodeRetries >= data2.maxDecodeRetries then
							return
						end

						v14.retryScheduled = true
						task.delay(data2.decodeRetryDelayMs / 1000, function()
							v14.retryScheduled = false

							if flag or v7[v13] ~= v14 or v9 ~= v13 or not v14.decoded then
								return
							end

							if not data.getPlaybackActive(false) then
								return
							end

							local readiness = v14.controller.getState(false).readiness

							if readiness == "Ready" or readiness == "Failed" then
								return
							end

							v14.decodeRetries += 1

							v14.controller.releaseDecoder()
							v14.controller.decode()
							scheduleDecodeRetry(v13, v14)
						end)
					end
				end
			end)
			flag2 = true
		end

		if flag2 then
			local controllers = {}

			for k, v11 in v7 do
				controllers[k] = v11.controller
			end

			v10(controllers)
		end

		for k, v11 in v7 do
			local v12 = momentIdSet2[k] == true

			if v12 and not v11.decoded then
				v11.decodeStartedAt = now()
				v11.controller.decode()
				v11.decoded = true
			elseif not v12 and v11.decoded then
				v11.controller.releaseDecoder()
				v11.decoded = false
			end
		end

		for k, v11 in v7 do
			local v12 = k == momentId

			if v11.active == v12 then
				continue
			end

			v11.controller.setActive(v12)
			v11.active = v12

			if getUserMuted ~= nil then
				v11.userMuted = nil
			end
		end

		if getUserMuted ~= nil then
			local v11 = getUserMuted
			local v12 = if momentId ~= nil then v7[momentId] else nil

			if v12 ~= nil then
				local v13 = v11(p5)

				if v12.userMuted ~= v13 then
					v12.controller.audio.setMasterMuted(v13)
					v12.userMuted = v13
				end
			end
		end

		local v11 = if momentId ~= nil then v7[momentId] else nil
		local v12 = not (v11 == nil) and v11.controller.getState(p5).readiness == "Ready"

		if v8 ~= nil and v8 ~= momentId then
			if v7[v8] ~= nil then
				v7[v8].controller.pause()
			end

			v8 = nil
		end

		local v13 = not (v11 == nil) and v11.controller.getState(p5).isPlaying

		if v13 then
			v8 = momentId
		end

		if playbackActive and v11 ~= nil and v12 then
			if canAutoPlay and v8 ~= momentId then
				if v8 ~= nil and v7[v8] ~= nil then
					v7[v8].controller.pause()
				end

				v8 = momentId
				v11.controller.play()

				if not v11.recordedTtff then
					v11.recordedTtff = true
					local decodeStartedAt = v11.decodeStartedAt

					if decodeStartedAt ~= nil and momentId ~= nil then
						p2.recordTimeToFirstFrame({
							momentId = momentId,
							durationSeconds = now() - decodeStartedAt
						})
					end
				end
			end
		elseif v8 ~= nil then
			if v7[v8] ~= nil then
				v7[v8].controller.pause()
			end

			v8 = nil
		end
	end

	local effect = createEffect(function(p5)
		if flag then
			return
		end

		reconcile(p5)
	end)

	return {
		getControllerFor = function(p5)
			local v11 = v7[p5]

			if v11 == nil then
				return nil
			end

			return v11.controller
		end,
		getControllerMap = signal,
		dispose = function()
			if flag then
				return
			end

			flag = true
			effect()

			for k, v11 in v7 do
				v11.controller.dispose()
			end

			table.clear(v7)
			v8 = nil
			v10({})
		end
	}
end

return createMediaPreloadCoordinator
