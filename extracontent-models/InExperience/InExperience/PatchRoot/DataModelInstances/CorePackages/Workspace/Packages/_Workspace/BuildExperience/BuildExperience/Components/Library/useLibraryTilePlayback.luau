local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local MediaPlayback = require(parent.MediaPlayback)
local Navigation = require(parent.Navigation)
local React = require(parent.React)
local RoactNavigation = require(parent.RoactNavigation)
local Signals = require(parent.Signals)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function useLibraryTilePlayback(data)
	local v = Navigation.useNavigation()
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(false)
	local state3, setState3 = React.useState(nil)

	local ref = React.useRef(nil)

	if state3 == nil or state3.soundId ~= state or state3.store ~= ref.current then
		state3 = nil
	end

	React.useEffect(function()
		if state == nil then
			return nil
		end

		local soundId = state
		local audioPlaybackStore = MediaPlayback.getAudioPlaybackStore(false)
		local audioStore = audioPlaybackStore.getOrCreateAudioStore(soundId, false)
		ref.current = audioStore
		local effect = Signals.createEffect(function(p)
			setState3({
				soundId = soundId,
				store = audioStore,
				isLoaded = audioStore.getIsLoaded(p),
				isPlaying = audioStore.getIsPlaying(p)
			})
		end)
		local thread = task.delay(15, function()
			if not audioStore.getIsLoaded(false) then
				setState2(false)
				setState(nil)
			end
		end)
		return function()
			ref.current = nil
			task.cancel(thread)
			effect()
			audioStore.stop()
			audioPlaybackStore.destroyAudioStore(soundId, false)
		end
	end, { state })

	React.useEffect(function()
		if state2 and state3 ~= nil and state3.isLoaded then
			setState2(false)
			MediaPlayback.getAudioPlaybackStore(false).pauseAll()
			state3.store.play()
		end
	end, { state2, state3 })

	local v2 = state == nil or data.isOpen and table.find(data.visibleSoundIds, state) ~= nil
	React.useEffect(function()
		if not v2 then
			setState2(false)
			setState(nil)
		end
	end, { v2 })

	React.useEffect(function()
		if v == nil then
			return nil
		end

		local v3 = v.addListener(RoactNavigation.Events.WillBlur, function()
			setState2(false)
			setState(nil)
		end)
		return function()
			v3.remove()
		end
	end, { v or false })
	local v3

	if state3 == nil then
		v3 = false
	else
		v3 = state3.isPlaying
	end

	local surface = data.surface
	local onTogglePlayback = React.useCallback(function(p: string)
		local v4 = p == state and (v3 or state2)

		if v4 then
			setState2(false)

			if state3 ~= nil then
				state3.store.pause()
			end
		else
			setState(p)
			setState2(true)
		end

		sendBuildExperienceEvent("LIBRARY_ASSET_CLICK", {
			universeId = game.GameId,
			placeId = game.PlaceId
		}, {
			surface = surface,
			kind = "Sound",
			action = v4 and "tile_pause" or "tile_play"
		})
	end, { state, state3, v3, state2, surface })
	local playingSoundId

	if v3 or state2 then
		playingSoundId = state
	end

	return { playingSoundId = playingSoundId, onTogglePlayback = onTogglePlayback }
end

return useLibraryTilePlayback
