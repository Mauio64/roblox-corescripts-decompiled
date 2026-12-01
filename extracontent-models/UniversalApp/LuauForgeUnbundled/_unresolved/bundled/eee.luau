local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
require("@luauforge/bundled/dSk")

local module = require("@luauforge/bundled/eef")
local module2 = require("@luauforge/bundled/eeg")

local module3 = require("@luauforge/bundled/eeh")
local module4 = require("@luauforge/bundled/eei")
local module5 = require("@luauforge/bundled/eej")
local module6 = require("@luauforge/bundled/eek")
local module7 = require("@luauforge/bundled/eel")
local module8 = require("@luauforge/bundled/dMr")

return Rodux.createReducer({
	lastSuccessfulPoseEmoteAssetId = nil,
	emoteAssetId = nil,
	fieldOfViewDeg = nil,
	ppeVersion = { [module7.Closeup] = 0, [module7.FullBody] = 0 },
	ppeEmoteLoadingCount = 0
}, {
	[module5.name] = function(p2, p3)
		local v8 = p2.ppeEmoteLoadingCount + 1
		return Cryo.Dictionary.join(p2, { ppeEmoteLoadingCount = v8 })
	end,
	[module4.name] = function(p2, p3)
		local v8 = p2.ppeEmoteLoadingCount - 1

		if v8 < 0 then
			module8("newPPEEmoteLoadingCount is less than 0")
		end

		return Cryo.Dictionary.join(p2, { ppeEmoteLoadingCount = v8 })
	end,
	[module3.name] = function(p2, p3)
		local lastSuccessfulPoseEmoteAssetId = p3.lastSuccessfulPoseEmoteAssetId or Cryo.None
		return Cryo.Dictionary.join(p2, {
			lastSuccessfulPoseEmoteAssetId = lastSuccessfulPoseEmoteAssetId
		})
	end,
	[module.name] = function(p2, p3)
		local emoteAssetId = p3.emoteAssetId or Cryo.None
		return Cryo.Dictionary.join(p2, { emoteAssetId = emoteAssetId })
	end,
	[module2.name] = function(p2, p3)
		local fieldOfViewDeg = p3.fieldOfViewDeg or Cryo.None
		return Cryo.Dictionary.join(p2, { fieldOfViewDeg = fieldOfViewDeg })
	end,
	[module6.name] = function(p2, p3)
		local v9 = Cryo.Dictionary.join(p2.ppeVersion, {
			[p3.thumbnailType] = p2.ppeVersion[p3.thumbnailType] + 1
		})

		return Cryo.Dictionary.join(p2, { ppeVersion = v9 })
	end
})
