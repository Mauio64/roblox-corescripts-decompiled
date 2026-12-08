local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local MediaPlayback = require(parent.MediaPlayback)
local Navigation = require(parent.Navigation)
local React = require(parent.React)
local RoactNavigation = require(parent.RoactNavigation)
local SignalsReact = require(parent.SignalsReact)
require(script.Parent.LibraryAudioPlayerView)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceLibraryAudioScrub = require(BuildExperience.Flags.FFlagBuildExperienceLibraryAudioScrub)
local useLibraryAudioScrub = require(script.Parent.useLibraryAudioScrub)

local function useLibraryAudioPlayerViewModel(data)
	local isActive = data.isActive ~= false
	local audioStore = MediaPlayback.useAudioStore(data.soundId, false)
	local v = Navigation.useNavigation()
	local state, setState = React.useState(v == nil or v.isFocused())
	React.useEffect(function()
		setState(v == nil or v.isFocused())

		if v == nil then
			return nil
		end

		local v2 = v.addListener(RoactNavigation.Events.WillFocus, function()
			setState(true)
		end)
		local v3 = v.addListener(RoactNavigation.Events.WillBlur, function()
			setState(false)
		end)
		return function()
			v2.remove()
			v3.remove()
		end
	end, { v or false })
	local isPlaying = SignalsReact.useSignalState(audioStore.getIsPlaying)
	local v2 = SignalsReact.useSignalState(audioStore.getIsLoaded)
	local duration = SignalsReact.useSignalState(audioStore.getDuration)
	local elapsed = SignalsReact.useSignalBinding(audioStore.getElapsed)
	local state2, setState2 = React.useState(false)

	React.useEffect(function()
		setState2(false)

		if v2 then
			return nil
		end

		local thread = task.delay(15, function()
			setState2(true)
			sendBuildExperienceEvent("LIBRARY_FETCH_FAILED", {
				universeId = game.GameId,
				placeId = game.PlaceId
			}, {
				surface = "Detail",
				kind = "Sound",
				reason = "audio_load_timeout"
			})
		end)
		return function()
			task.cancel(thread)
		end
	end, { audioStore, v2 })

	local onTogglePlayback = React.useCallback(function()
		if not (v2 and state and isActive) then
			return
		end

		if isPlaying then
			audioStore.pause()
		else
			MediaPlayback.getAudioPlaybackStore(false).pauseAll()
			audioStore.play()
		end

		sendBuildExperienceEvent("LIBRARY_ASSET_CLICK", {
			universeId = game.GameId,
			placeId = game.PlaceId
		}, {
			surface = "Detail",
			kind = "Sound",
			action = isPlaying and "pause" or "play"
		})
	end, { audioStore, v2, isPlaying, state, isActive })

	local ref = React.useRef(false)
	local onSeekStarted = React.useCallback(function()
		ref.current = v2 and isActive and state and isPlaying
		audioStore.pause()
	end, { audioStore, v2, isActive, state, isPlaying })
	local onSeek = React.useCallback(function(value: number)
		if v2 and isActive and state then
			audioStore.seek(math.clamp(value, 0, 1) * duration)
		end
	end, { audioStore, duration, v2, isActive, state })
	local onSeekEnded = React.useCallback(function()
		if ref.current and isActive and state then
			audioStore.play()
		end

		ref.current = false
	end, { audioStore, isActive, state })
	local v3

	if FFlagBuildExperienceLibraryAudioScrub then
		v3 = useLibraryAudioScrub({
			audioStore = audioStore,
			elapsed = elapsed,
			duration = duration,
			canSeek = v2 and isActive and state
		})
	end

	React.useEffect(function()
		if not state then
			audioStore.stop()
		elseif not isActive then
			audioStore.pause()
		end
	end, { audioStore, state, isActive })

	React.useEffect(function()
		return function()
			audioStore.stop()
		end
	end, { audioStore })

	local v4 = {
		isCompact = data.isCompact,
		title = data.title,
		artist = data.soundLabel or "",
		isPlaying = isPlaying,
		elapsed = 0,
		progress = 0,
		duration = 0,
		onTogglePlayback = 0,
		onSeek = 0,
		onSeekStarted = 0,
		onSeekEnded = 0,
		scrubWithPointer = 0,
		unavailableText = 0,
		status = 0
	}

	if v3 ~= nil then
		elapsed = v3.elapsed
	end

	v4.elapsed = elapsed
	local progress

	if v3 ~= nil then
		progress = v3.progress
	end

	v4.progress = progress
	v4.duration = duration
	v4.onTogglePlayback = onTogglePlayback

	if v3 ~= nil then
		onSeek = v3.onScrub
	end

	v4.onSeek = onSeek

	if v3 ~= nil then
		onSeekStarted = v3.onScrubStarted
	end

	v4.onSeekStarted = onSeekStarted

	if v3 ~= nil then
		onSeekEnded = v3.onScrubEnded
	end

	v4.onSeekEnded = onSeekEnded
	v4.scrubWithPointer = v3 ~= nil or nil
	v4.unavailableText = data.unavailableText
	v4.status = v2 and "Ready" or state2 and "Failed" or "Loading"
	return v4
end

return useLibraryAudioPlayerViewModel
