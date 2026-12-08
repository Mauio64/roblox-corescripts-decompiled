local parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local VideoPlayer = require(parent.VideoPlayer)
local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return {
	create = function(object, p: number)
		local videoLengthMs = math.round(p * 1000)

		local function PlaceholderVideo(props)
			local v = useTokens()
			local ref = React.useRef(props)
			ref.current = props
			local ref2 = React.useRef(0)
			local ref3 = React.useRef(0)

			React.useEffect(function()
				local current = ref.current

				if current.onAspectRatioChanged then
					current.onAspectRatioChanged(16 / 9)
				end

				if current.onLoadingStateChanged then
					current.onLoadingStateChanged(VideoPlayer.VideoLoadingState.Loaded)
				end
			end, {})

			React.useEffect(function()
				local videoPlaybackStateRef = props.videoPlaybackStateRef

				if videoPlaybackStateRef == nil then
					return
				end

				local function fn()
					return {
						isPlaying = ref.current.shouldStartPlayback and ref3.current == 0,
						playbackPositionMs = math.round(ref2.current * 1000),
						videoLengthMs = videoLengthMs,
						loopCount = 0,
						endedCount = ref3.current,
						audioLevel = 0
					}
				end

				videoPlaybackStateRef.current = fn
				return function()
					if videoPlaybackStateRef.current == fn then
						videoPlaybackStateRef.current = nil
					end
				end
			end, { props.videoPlaybackStateRef })

			React.useEffect(function()
				local connection = object:Connect(function(p2: number)
					local current = ref.current

					if not current.shouldStartPlayback or ref3.current > 0 then
						return
					end

					ref2.current = math.min(p, ref2.current + p2)

					if p <= ref2.current then
						ref3.current += 1

						if current.onVideoEnded then
							current.onVideoEnded()
						end
					end
				end)
				return function()
					connection:Disconnect()
				end
			end, {})

			return React.createElement(
				View,
				{
					testId = "interstitial-ad-player--studio-placeholder-video",
					Size = props.Size,
					ZIndex = props.ZIndex,
					backgroundStyle = v.Color.Extended.Black.Black_100
				},
				{
					Labels = React.createElement(
						View,
						{
							tag = "col align-x-center gap-small position-center-center anchor-center-center size-full-0 auto-y padding-x-xlarge"
						},
						{
							TopLabel = React.createElement(Text, {
								LayoutOrder = 1,
								Text = "A video ad would play here",
								tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-center content-emphasis"
							}),
							MiddleLabel = React.createElement(Text, {
								LayoutOrder = 2,
								Text = "Your game loads behind this ad. Make sure join-time moments start after the ad ends",
								tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default"
							}),
							BottomLabel = React.createElement(Text, {
								LayoutOrder = 3,
								Text = "Turn this on or off in Player Emulator.",
								tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default"
							})
						}
					)
				}
			)
		end

		return PlaceholderVideo
	end
}
