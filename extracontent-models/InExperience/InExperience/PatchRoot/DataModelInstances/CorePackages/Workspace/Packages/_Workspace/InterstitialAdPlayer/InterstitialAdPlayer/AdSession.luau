local parent = script.Parent

require(parent.types)

local defineFastInt = game:DefineFastInt("LuaAppInterstitialAdStallTimeoutMs", 8000)

local frozen = table.freeze({
	Completed = "Completed",
	Skipped = "Skipped",
	Failed = "Failed",
	Cancelled = "Cancelled"
})

local frozen2 = table.freeze({
	LoadFailed = 401,
	LoadTimeout = 402,
	RenderTimeout = 405,
	PlaybackFailed = 400
})

local v = { WhyThisAd = true, ReportAd = true, Browser = true }

local v2 = { 25, 50, 75 }

local AdSession = {}
AdSession.__index = AdSession

AdSession.Result = frozen

AdSession.StartTimeoutSeconds = 8
AdSession.StallTimeoutSeconds = defineFastInt / 1000

AdSession.MaxFrameSeconds = 1

AdSession.JoiningServerSeconds = 3
AdSession.JoiningServerAfterResumeSeconds = 3

AdSession.ViewableSeconds = 2
AdSession.EnterFadeSeconds = 0.6

AdSession.MaxCarriedAdvanceSeconds = 0.1

function AdSession.new(config)
	return (setmetatable({
		config = config,
		phase = "Loading",
		result = nil,
		loaded = false,
		shown = false,
		endedBeforeShown = false,
		position = 0,
		length = 0,
		carriedAdvance = 0,
		watchedSeconds = 0,
		loadingSeconds = 0,
		stalledSeconds = 0,
		userPaused = false,
		overlay = nil,
		muted = false,
		backgrounded = false,
		toggleCount = 0,
		joiningServerUntil = config.joiningServerSeconds or AdSession.JoiningServerSeconds,
		playSeconds = 0,
		audibleSeconds = 0,
		viewableRun = 0,
		viewableSent = false,
		quartilesSent = {},
		completeSent = false,
		backgroundCount = 0,
		backgroundSeconds = 0,
		backgroundedAtMs = nil,
		returnedAtMs = nil,
		clock = 0,
		loadedAt = nil,
		audioLevel = 0,
		maxAudioLevel = 0,
		audibleInViewSeconds = 0,
		fullScreenSeconds = 0,
		enterFade = nil,
		readySent = false
	}, AdSession))
end

local function ms(p: number) -- 10 equivalent calls inferred from this helper
	return (math.round(p * 1000))
end

function AdSession:isActive(): boolean
	return self.phase == "Loading" or self.phase == "Playing"
end

local function isCovered(object) -- 3 equivalent calls inferred from this helper
	local backgrounded = object.backgrounded

	if not backgrounded then
		if object.overlay == nil then
			return false
		end

		return v[object.overlay] == true
	end

	return backgrounded
end

function AdSession:isHeld()
	local v3 = self.userPaused or self.backgrounded

	if not v3 then
		if self.overlay == nil then
			return false
		end

		return v[self.overlay] == true
	end

	return v3
end

local function hasClickThrough(object): boolean -- 2 equivalent calls inferred from this helper
	local clickThroughUrl = object.config.clickThroughUrl

	return clickThroughUrl ~= nil
		and string.match(clickThroughUrl, "^https://") ~= nil
		and string.find(clickThroughUrl, "[<>]") == nil
		and #clickThroughUrl <= 4096
end

local function progressPercent(p) -- 3 equivalent calls inferred from this helper
	if p.length <= 0 then
		return 0
	end

	return (math.clamp(p.position / p.length * 100, 0, 100))
end

local function measure(data, p)
	local fields = {
		video_progress = progressPercent(data), -- inferred equivalent call
		video_length_ms = ms(data.length), -- inferred equivalent call
		video_cumulative_playtime_ms = ms(data.playSeconds), -- inferred equivalent call
		cumulative_audio_playback_duration_ms = ms(data.audibleSeconds), -- inferred equivalent call
		background_count = data.backgroundCount,
		cumulative_background_duration_ms = ms(data.backgroundSeconds), -- inferred equivalent call
		max_audio_level = data.maxAudioLevel,
		cumulative_ad_full_screen_duration_ms = ms(data.fullScreenSeconds), -- inferred equivalent call
		dwell_duration_ms = not data.loadedAt and 0 or ms(data.clock - data.loadedAt) -- inferred equivalent call
	}

	local fields2 = p.fields

	if fields2 then
		for k, field in fields2 do
			fields[k] = field
		end
	end

	return {
		kind = "Measure",
		event = { name = p.name, fields = fields }
	}
end

local function resumed(p) -- 3 equivalent calls inferred from this helper
	p.joiningServerUntil = p.watchedSeconds + AdSession.JoiningServerAfterResumeSeconds
end

local function finish(state, p, unload_reason: string, items)
	if state.result ~= nil then
		return {}
	end

	state.result = p
	state.phase = p == frozen.Cancelled and "Finished" or "Entering"
	local result = {}

	if state.overlay == "Browser" then
		table.insert(result, { kind = "CloseBrowser" })
	end

	state.overlay = nil
	state.userPaused = false

	if items then
		for _, item in items do
			table.insert(result, item)
		end
	end

	if state.loaded then
		local v3

		if state.length > 0 then
			v3 = math.min(state.playSeconds, state.length)
		else
			v3 = state.playSeconds
		end

		local video_cumulative_playtime_ms = ms(v3) -- inferred equivalent call
		table.insert(result, measure(state, {
			name = "ImmersiveAdUnload",
			fields = {
				unload_reason = unload_reason,
				video_cumulative_playtime_ms = video_cumulative_playtime_ms,
				cumulative_50_percent_in_view_duration_ms = video_cumulative_playtime_ms,
				is_viewability_measurable = true
			}
		}))
	end

	table.insert(result, { kind = "Result", result = p, watchedSeconds = state.watchedSeconds })
	return result
end

local function errorEvent(p, error_stage: string, error_code: number, error_message: string)
	return measure(p, {
		name = "ImmersiveAdVideoGenericError",
		fields = {
			error_stage = error_stage,
			error_code = error_code,
			error_message = error_message
		}
	})
end

function AdSession:videoLoaded()
	if self.phase ~= "Loading" or self.loaded then
		return {}
	end

	self.loaded = true
	self.loadedAt = self.clock
	return { measure(self, { name = "ImmersiveAdLoad" }) }
end

local function completion(state)
	return measure(state, {
		name = "ImmersiveAdVideoProgress",
		fields = {
			video_progress = 100,
			average_percent_seen_pre_event = 100,
			quartile_4_audible = state.audioLevel,
			cumulative_100_percent_audible_time_ms = ms(state.audibleInViewSeconds) -- inferred equivalent call
		}
	})
end

local function reportProgress(state, list)
	local v3 = progressPercent(state) -- inferred equivalent call

	for _, video_progress in v2 do
		if not (video_progress <= v3) or state.quartilesSent[video_progress] then
			continue
		end

		state.quartilesSent[video_progress] = true
		table.insert(list, measure(state, {
			name = "ImmersiveAdVideoProgress",
			fields = { video_progress = video_progress, average_percent_seen_pre_event = 100 }
		}))
	end

	if v3 >= 99 and not state.completeSent then
		state.completeSent = true
		table.insert(list, completion(state))
	end
end

local function advancePlaying(object, data, p: number, p2: number, flag: boolean, list)
	object.watchedSeconds = math.max(object.watchedSeconds, data.position)
	local v3 = not object:isHeld()
	local v4 = not isCovered(object) -- inferred equivalent call

	local v5 = v3 and data.audioLevel > 0

	if v3 then
		object.playSeconds += p2
		object.maxAudioLevel = math.max(object.maxAudioLevel, data.audioLevel)
	end

	if v5 then
		object.audibleSeconds += p2

		if v4 then
			object.audibleInViewSeconds += p2
		end
	end

	if v4 then
		object.fullScreenSeconds += p
	end

	reportProgress(object, list)

	if v3 and v4 and flag then
		object.viewableRun += p2
	else
		object.viewableRun = 0
	end

	if not object.viewableSent and object.viewableRun >= AdSession.ViewableSeconds then
		object.viewableSent = true
		table.insert(list, measure(object, {
			name = "ImmersiveAdViewableImpression",
			fields = {
				max_50_percent_in_view_duration_ms = ms(object.viewableRun), -- inferred equivalent call
				impression_start_timestamp_ms = data.nowMs - ms(object.viewableRun), -- inferred equivalent call
				impression_end_timestamp_ms = data.nowMs,
				average_percent_seen = 100,
				is_viewability_measurable = true
			}
		}))
	end
end

function AdSession:advance(data)
	local result = {}

	if self.phase == "Entering" then
		if self.enterFade == nil then
			self.enterFade = 0
		else
			self.enterFade = math.min(AdSession.EnterFadeSeconds, self.enterFade + data.dt)
		end

		if not self.readySent and self.enterFade >= AdSession.EnterFadeSeconds then
			self.readySent = true
			table.insert(result, { kind = "ReadyToEnter" })
		end

		return result
	else
		if not self:isActive() then
			return result
		end

		self.clock += data.dt

		local v3 = math.min(data.dt, AdSession.MaxFrameSeconds)

		if self.returnedAtMs ~= nil then
			v3 = math.min(v3, math.max(0, data.nowMs - self.returnedAtMs) / 1000)
			self.returnedAtMs = nil
		end

		local v4 = data.position > self.position
		local v5 = math.max(0, data.position - self.position) + self.carriedAdvance
		local v6 = math.min(data.dt, v5)
		self.carriedAdvance = self:isHeld() and 0 or math.min(v5 - v6, AdSession.MaxCarriedAdvanceSeconds)
		self.position = data.position
		self.length = data.length
		self.audioLevel = data.audioLevel

		if isCovered(self) and not self.backgrounded then -- inferred equivalent call
			self.backgroundSeconds += v3
		end

		if self.phase == "Loading" then
			if self.loaded and data.position > 0 and not self:isHeld() then
				self.phase = "Playing"
				self.shown = true
				table.insert(result, measure(self, {
					name = "ImmersiveAdVideoProgress",
					fields = {
						video_progress = 0,
						video_player_state = "autoplayed",
						screen_width = data.screenSize.X,
						screen_height = data.screenSize.Y,
						ad_width = data.adSize.X,
						ad_height = data.adSize.Y
					}
				}))
			elseif not self:isHeld() then
				self.loadingSeconds += v3

				if self.loadingSeconds >= (self.config.startTimeoutSeconds or AdSession.StartTimeoutSeconds) then
					local v7

					if self.loaded then
						v7 = errorEvent(self, "render", frozen2.RenderTimeout, "the video loaded but showed no frame")
					else
						v7 = errorEvent(self, "load", frozen2.LoadTimeout, "the video didn't load")
					end

					return finish(self, frozen.Failed, "error", { v7 })
				end
			end
		end

		if self.phase ~= "Playing" then
			return result
		end

		advancePlaying(self, data, v3, v6, v4, result)

		if self.endedBeforeShown then
			for _, v7 in self:videoEnded() do
				table.insert(result, v7)
			end

			return result
		end

		self.stalledSeconds = (self:isHeld() or v4) and 0 or self.stalledSeconds + v3

		if AdSession.StallTimeoutSeconds > 0 and self.stalledSeconds >= AdSession.StallTimeoutSeconds then
			if self.completeSent then
				return finish(self, frozen.Completed, "completed_auto_close", result)
			end

			table.insert(result, errorEvent(self, "playback", frozen2.PlaybackFailed, "the video stopped playing"))
			return finish(self, frozen.Failed, "error", result)
		end

		return result
	end
end

function AdSession:setVisible(flag: boolean, p: number)
	if flag ~= self.backgrounded or not self:isActive() then
		return {}
	end

	if flag then
		self.backgroundSeconds += math.max(0, p - (self.backgroundedAtMs or p)) / 1000
		self.backgroundedAtMs = nil
		self.backgrounded = false
		self.returnedAtMs = p

		if self.phase == "Playing" and not self:isHeld() then
			resumed(self) -- inferred equivalent call
		end
	else
		if not isCovered(self) then -- inferred equivalent call
			self.backgroundCount += 1
		end

		self.backgroundedAtMs = p
		self.backgrounded = true

		self.viewableRun = 0
	end

	return {}
end

function AdSession:videoEnded()
	if self.phase == "Loading" and self.loaded then
		self.endedBeforeShown = true
		return {}
	end

	if self.phase ~= "Playing" then
		return {}
	end

	if self.length > 0 then
		self.position = self.length
	end

	self.watchedSeconds = math.max(self.watchedSeconds, self.position)
	local v3 = {}
	reportProgress(self, v3)

	if not self.completeSent then
		self.completeSent = true
		table.insert(v3, completion(self))
	end

	return finish(self, frozen.Completed, "completed_auto_close", v3)
end

function AdSession.videoFailed(p)
	if p.phase == "Loading" then
		return finish(p, frozen.Failed, "error", {
			errorEvent(p, "load", frozen2.LoadFailed, "the video couldn't load")
		})
	end

	if p.phase == "Playing" then
		return finish(p, frozen.Failed, "error", {
			errorEvent(p, "playback", frozen2.PlaybackFailed, "the video failed while playing")
		})
	end

	return {}
end

local function holdsControls(object): boolean -- 3 equivalent calls inferred from this helper
	return object.overlay ~= nil and object.overlay ~= "Browser"
end

local function closeBrowser(object) -- 2 equivalent calls inferred from this helper
	local v3 = object:closeOverlay()
	table.insert(v3, { kind = "CloseBrowser" })
	return v3
end

function AdSession:togglePause()
	if self.overlay == "Menu" then
		self.overlay = nil
		return {}
	end

	if self.overlay == "Browser" then
		return closeBrowser(self) -- inferred equivalent call
	end

	if self.phase ~= "Playing" or self.overlay ~= nil then
		return {}
	end

	self.userPaused = not self.userPaused
	self.toggleCount += 1

	self.viewableRun = 0

	if self.userPaused then
		return { measure(self, { name = "ImmersiveAdVideoPause" }) }
	end

	resumed(self) -- inferred equivalent call
	return { measure(self, { name = "ImmersiveAdVideoResume" }) }
end

function AdSession:toggleMute()
	if self:isActive() and not holdsControls(self) then -- inferred equivalent call
		self.muted = not self.muted

		if self.shown then
			return { measure(self, {
					name = self.muted and "ImmersiveAdVideoMute" or "ImmersiveAdVideoUnmute"
				}) }
		end

		return {}
	end

	return {}
end

function AdSession:canOpenOverlay(p: string)
	if not self:isActive() or self.overlay == p or self.overlay ~= nil and self.overlay ~= "Menu" then
		return false
	end

	return p ~= "Browser" or hasClickThrough(self) -- inferred equivalent call
end

function AdSession:openOverlay(overlay: string)
	if not self:canOpenOverlay(overlay) then
		return {}
	end

	if v[overlay] then
		if not self.backgrounded then
			self.backgroundCount += 1
		end

		self.viewableRun = 0
	end

	self.overlay = overlay

	if not self.shown then
		return {}
	end

	if overlay == "Browser" then
		return { measure(self, {
				name = "ImmersiveAdClickCTA",
				fields = { click_element = "cta_button", is_end_card_visible = false }
			}) }
	elseif overlay == "WhyThisAd" then
		return { measure(self, {
				name = "ImmersiveAdClickCTA",
				fields = { click_element = "ad_info", is_end_card_visible = false }
			}) }
	end

	return {}
end

function AdSession:closeOverlay()
	local overlay = self.overlay

	if overlay == nil then
		return {}
	end

	self.overlay = nil

	if v[overlay] and not self.userPaused then
		resumed(self) -- inferred equivalent call
	end

	return {}
end

function AdSession:canSkip(): boolean
	local skipAfterSeconds = self.config.skipAfterSeconds
	return self.phase == "Playing" and skipAfterSeconds ~= nil and skipAfterSeconds <= self.watchedSeconds
end

function AdSession:skip()
	if holdsControls(self) or not self:canSkip() then -- inferred equivalent call
		return {}
	end

	return finish(self, frozen.Skipped, "skip")
end

function AdSession:back(p: string)
	if not self:isActive() then
		return {}
	end

	if p == "Device" and self.overlay ~= nil then
		if self.overlay ~= "Browser" then
			return (self:closeOverlay())
		end

		return closeBrowser(self) -- inferred equivalent call
	end

	if holdsControls(self) then -- inferred equivalent call
		return {}
	end

	return finish(self, frozen.Cancelled, p == "Button" and "close_button" or "system_back")
end

local function showsJoiningServer(object): boolean
	if object.phase == "Finished" or object.phase == "Entering" then
		return object.result ~= frozen.Cancelled
	end

	return object.phase == "Playing"
		and not (object:isHeld() or object:canSkip())
		and object.watchedSeconds < object.joiningServerUntil
end

function AdSession:view()
	local v3 = {
		isActive = self:isActive(),
		isHeld = self:isHeld(),
		userPaused = self.userPaused,
		overlay = self.overlay,
		muted = self.muted,
		hasClickThrough = hasClickThrough(self), -- inferred equivalent call
		isSkippable = self.config.skipAfterSeconds ~= nil,
		canSkip = self:canSkip(),
		secondsUntilSkip = math.max(0, (math.ceil((self.config.skipAfterSeconds or 0) - self.watchedSeconds))),
		showsJoiningServer = 0,
		toggleCount = 0
	}
	local showsJoiningServer2

	if self.phase == "Finished" or self.phase == "Entering" then
		showsJoiningServer2 = self.result ~= frozen.Cancelled
	elseif self.phase == "Playing" then
		showsJoiningServer2 = not self:isHeld() and not self:canSkip() and self.watchedSeconds < self.joiningServerUntil
	else
		showsJoiningServer2 = false
	end

	v3.showsJoiningServer = showsJoiningServer2
	v3.toggleCount = self.toggleCount
	return v3
end

function AdSession.progress(p)
	return progressPercent(p) / 100 -- inferred equivalent call
end

function AdSession.enterFadeProgress(p)
	if p.enterFade then
		return p.enterFade / AdSession.EnterFadeSeconds
	end

	return 0
end

return AdSession
