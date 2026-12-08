local parent = script:FindFirstAncestor("BuildExperience").Parent

require(parent.MediaPlayback)
local React = require(parent.React)

local function useLibraryAudioScrub(data)
	local audioStore = data.audioStore
	local elapsed = data.elapsed
	local duration = data.duration
	local scrub, v = React.useBinding(-1)
	local ref = React.useRef(false)
	ref.current = data.canSeek
	local ref2 = React.useRef(duration)
	ref2.current = duration

	local elapsed2 = React.useMemo(function()
		return React.joinBindings({ elapsed = elapsed, scrub = scrub }):map(function(p)
			if p.scrub == -1 then
				return p.elapsed
			end

			return p.scrub * duration
		end)
	end, { elapsed, scrub, duration })
	local progress = React.useMemo(function()
		return React.joinBindings({ elapsed = elapsed, scrub = scrub }):map(function(p)
			if p.scrub ~= -1 then
				return p.scrub
			end

			if duration > 0 then
				return (math.clamp(p.elapsed / duration, 0, 1))
			end

			return 0
		end)
	end, { elapsed, scrub, duration })

	local onScrubStarted = React.useCallback(function()
		if ref.current then
			v(progress:getValue())
		end
	end, { progress })
	local onScrub = React.useCallback(function(value: number)
		local v2 = math.clamp(value, 0, 1)

		if scrub:getValue() ~= -1 then
			v(v2)
		elseif ref.current then
			audioStore.seek(v2 * ref2.current)
		end
	end, { audioStore, scrub })
	local onScrubEnded = React.useCallback(function()
		local value = scrub:getValue()
		v(-1)

		if value ~= -1 and ref.current then
			audioStore.seek(value * ref2.current)
		end
	end, { audioStore, scrub })

	React.useEffect(function()
		if not data.canSeek then
			v(-1)
		end
	end, { data.canSeek })

	return {
		elapsed = elapsed2,
		progress = progress,
		onScrubStarted = onScrubStarted,
		onScrub = onScrub,
		onScrubEnded = onScrubEnded
	}
end

return useLibraryAudioScrub
