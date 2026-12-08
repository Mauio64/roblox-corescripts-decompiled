local parent = script:FindFirstAncestor("LogReporting").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableLuaLogReporterMultipleLogs = SharedFlags.FFlagEnableLuaLogReporterMultipleLogs
local AuthCommon = require(parent.AuthCommon)
local Base64 = AuthCommon.Utils.Base64

local random = Random.new()

local function generateHexString(p)
	local hexString = ""

	for _ = 1, p do
		local integer = random:NextInteger(1, 16)
		hexString ..= string.sub("0123456789abcdef", integer, integer)
	end

	return hexString
end

local function setHexStringSeed(p) -- 1 equivalent call inferred from this helper
	random = Random.new(p)
end

local function generateLogMetadata(p: number, p2: number, voiceEnabled: boolean)
	setHexStringSeed(math.floor(tick() * 1000 + p)) -- inferred equivalent call

	local reportId = generateHexString(10)
	local uuid = string.format(
		"%s-%s-%s-%s-%s",
		generateHexString(8),
		generateHexString(4),
		generateHexString(4),
		generateHexString(4),
		generateHexString(12)
	)

	local v = generateHexString(64)

	local attributes = {}
	attributes.reportId = reportId
	attributes.userId = p and tostring(p) or ""

	attributes.placeId = tostring(p2)
	attributes.voiceEnabled = voiceEnabled

	return {
		url = string.format(
			"https://console.backtrace.rbx.com/p/LogReports/debug?time=all&filters=%s",
			Base64.Encode("[[\"reportId\",\"equal\",\"" .. reportId .. "\"]]"):sub(0, -2)
		),
		reportId = reportId,
		fingerprint = Base64.Encode(v):sub(0, -2),
		uuid = uuid,
		desc = "clientDump",
		attributes = attributes
	}
end

local function reportDeviceLogs(object, p: number, p2: number, voiceEnabled: boolean)
	local v = generateLogMetadata(p, p2, voiceEnabled)

	if FFlagEnableLuaLogReporterMultipleLogs and game:GetEngineFeature("LogReporterMultipleLogs") then
		object:ReportMultipleLogs(v.fingerprint, v.uuid, v.desc, v.attributes, {}, 2)
	else
		object:ReportLog(v.fingerprint, v.uuid, v.desc, v.attributes, {})
	end

	return { url = v.url, reportId = v.reportId }
end

return reportDeviceLogs
