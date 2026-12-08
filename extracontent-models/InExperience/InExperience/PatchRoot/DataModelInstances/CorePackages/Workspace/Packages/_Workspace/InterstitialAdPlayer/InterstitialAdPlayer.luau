local script = script

require(script.types)

local InterstitialAdPlayer = {
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = nil,
	["jest.config"] = script["jest.config"]
}

local mount = require(script.mount)
InterstitialAdPlayer.mount = mount.mount

local EngineHost = require(script.EngineHost)
InterstitialAdPlayer.createEngineHost = EngineHost.createEngineHost

local StudioAd = require(script.StudioAd)
InterstitialAdPlayer.createStudioAd = StudioAd.createStudioAd
local StudioEnvironment = require(script.StudioEnvironment)
InterstitialAdPlayer.createStudioEnvironment = StudioEnvironment.new

InterstitialAdPlayer.FFlagLuaAppStudioPrerollAdSimulation = require(script.Flags.FFlagLuaAppStudioPrerollAdSimulation)
return InterstitialAdPlayer
