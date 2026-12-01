local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local React = require(parent.React)

local InterstitialAdPlayerView = require(InterstitialAdPlayer.Player.InterstitialAdPlayerView)
local useInterstitialAdPlayerViewModel = require(InterstitialAdPlayer.Player.useInterstitialAdPlayerViewModel)

local function InterstitialAdPlayerContainer(p)
	local v = useInterstitialAdPlayerViewModel(p)
	return React.createElement(InterstitialAdPlayerView, v)
end

return InterstitialAdPlayerContainer
