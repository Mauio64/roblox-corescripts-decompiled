local parent = script.Parent

require(parent.types)

local FFlagLuaAppInterstitialAdEndCard = require(parent.Flags.FFlagLuaAppInterstitialAdEndCard)

local defineFastInt = game:DefineFastInt("LuaAppInterstitialAdMeasurementThrottleHundredthsPercent", 10000)

local function makeConfig(eventName: string, description: string)
	return {
		eventName = eventName,
		backends = { "EventIngest" },
		throttlingPercentage = defineFastInt,
		lastUpdated = { 26, 11, 10 },
		description = description
	}
end

local v = {}
local standardizedFields = { "addOSInfo" }

for k, v2 in {
	ImmersiveAdLoad = "An interstitial ad's video is downloaded and ready to play.",
	ImmersiveAdVideoProgress = "An interstitial ad reached 0 (impression), 25, 50, 75 or 100 percent of its video.",
	ImmersiveAdViewableImpression = "An interstitial ad played on screen for 2 continuous seconds.",
	ImmersiveAdVideoMute = "The user muted an interstitial ad.",
	ImmersiveAdVideoUnmute = "The user unmuted an interstitial ad.",
	ImmersiveAdVideoPause = "The user paused an interstitial ad.",
	ImmersiveAdVideoResume = "The user resumed an interstitial ad.",
	ImmersiveAdClickCTA = "The user tapped a clickable element of an interstitial ad.",
	ImmersiveAdVideoGenericError = "An interstitial ad failed to load, render or play.",
	ImmersiveAdUnload = "An interstitial ad left the screen.",
	ImmersiveAdEndCardClose = FFlagLuaAppInterstitialAdEndCard and "An interstitial ad's end card closed: the user left it, or it joined the game by itself." or nil
} do
	v[k] = makeConfig(k, v2)
end

local MeasurementTelemetry = {}

function MeasurementTelemetry.fieldsFor(p, p2, data, client_event_timestamp: number)
	local fields = {
		universeid = string.format("%d", data.universeId),
		placeid = string.format("%d", data.placeId),
		ad_format = "Video2D",
		ad_instance_name = "InterstitialAd",
		client_event_timestamp = client_event_timestamp,
		encrypted_ad_tracking_data = p2.trackingData.encryptedAdTrackingData,
		encryption_metadata = p2.trackingData.encryptionMetadata
	}

	if data.playSessionId then
		fields.play_session_id = data.playSessionId
	end

	for k, field in p.fields do
		fields[k] = field
	end

	return fields
end

function MeasurementTelemetry.createSink(object, callback)
	return function(p, p2, p3)
		object:LogEvent(v[p.name] or makeConfig(p.name, p.name), {
			standardizedFields = standardizedFields,
			customFields = MeasurementTelemetry.fieldsFor(p, p2, p3, callback())
		})
	end
end

return MeasurementTelemetry
