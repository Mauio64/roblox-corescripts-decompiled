local script = script

require(script.types)

local InterstitialAdPlayer = {
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = script["jest.config"]
}

local mount = require(script.mount)
InterstitialAdPlayer.mount = mount.mount

local EngineHost = require(script.EngineHost)
InterstitialAdPlayer.createEngineHost = EngineHost.createEngineHost
return InterstitialAdPlayer
