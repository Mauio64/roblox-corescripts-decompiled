local parent = script.Parent.Parent

local Constants = require(parent.Constants)

local count = 0
local latestScreenshot = nil

local v = nil

local v2 = {}
local v3 = {}

local function dropLapsed(list)
	while #list > 0 and os.clock() - list[1].expectedAt > Constants.CaptureSaveTimeout do
		table.remove(list, 1)
	end
end

local function expectSave(list, captureGeneration: number?) -- 2 equivalent calls inferred from this helper
	dropLapsed(list)
	table.insert(list, { captureGeneration = captureGeneration, expectedAt = os.clock() })
end

local CaptureGenerations = {}

function CaptureGenerations.startScreenshot()
	count += 1
	latestScreenshot = count
	expectSave(v2, count) -- inferred equivalent call
	return count
end

function CaptureGenerations.getLatestScreenshot()
	return latestScreenshot
end

function CaptureGenerations.startRecording()
	count += 1
	v = count
	return count
end

function CaptureGenerations.endRecording()
	local captureGeneration = v
	v = nil
	expectSave(v3, captureGeneration) -- inferred equivalent call
	return captureGeneration
end

function CaptureGenerations.takeExpectedSave(flag: boolean)
	local v4 = if flag then v3 else v2
	dropLapsed(v4)
	local v5 = table.remove(v4, 1)
	return if v5 then v5.captureGeneration else nil
end

return CaptureGenerations
