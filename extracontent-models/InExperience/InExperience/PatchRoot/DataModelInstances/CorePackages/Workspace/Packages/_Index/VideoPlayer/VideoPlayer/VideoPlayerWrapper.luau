local VideoPlayer = script:FindFirstAncestor("VideoPlayer")
local parent = VideoPlayer.Parent

local React = require(parent.React)
local ArgCheck = require(parent.ArgCheck)

local FFlagLuaAppInterstitialAdVideoUsage = require(VideoPlayer.Flags.FFlagLuaAppInterstitialAdVideoUsage)

local function VideoPlayerWrapper(props)
	local videoContent = React.useMemo(function()
		return Content.fromUri(props.video)
	end, { props.video })

	local v = React.useCallback(function()
		if props.onVideoLooped then
			props.onVideoLooped()
		end
	end, { props.onVideoLooped })

	local v2 = React.useCallback(function()
		if props.onVideoEnded then
			props.onVideoEnded()
		end
	end, { props.onVideoEnded })

	React.useEffect(function()
		local current = props.videoPlayerRef.current
		local current2 = props.videoDisplayRef.current
		ArgCheck.assert(
			current ~= nil and current2 ~= nil,
			"VideoPlayerWrapper expects videoPlayer and videoDisplay refs to be set before wiring"
		)

		local wire = Instance.new("Wire")
		wire.SourceInstance = current
		wire.TargetInstance = current2
		wire.Parent = current

		local videoAudioOutput = Instance.new("AudioDeviceOutput")
		videoAudioOutput.Name = "VideoAudioOutput"
		videoAudioOutput.Parent = current

		local wire2 = Instance.new("Wire")
		wire2.SourceInstance = current
		wire2.TargetInstance = videoAudioOutput
		wire2.Parent = current

		return function()
			wire2:Destroy()
			videoAudioOutput:Destroy()
			wire:Destroy()
		end
	end, { props.videoPlayerRef, props.videoDisplayRef })

	local createElement = React.createElement
	local v3 = {}
	v3.Name = "VideoPlayer"
	v3.VideoContent = videoContent
	v3.Volume = props.muted and 0 or 1
	v3.Looping = props.looped or false
	local internalVideoUsage

	if FFlagLuaAppInterstitialAdVideoUsage then
		internalVideoUsage = props.internalVideoUsage
	end

	v3.InternalVideoUsage = internalVideoUsage
	v3[React.Event.DidLoop] = v
	v3[React.Event.DidEnd] = v2
	v3.ref = props.videoPlayerRef
	return createElement("VideoPlayer", v3)
end

return VideoPlayerWrapper
