local module = require("@luauforge/bundled/hTE")
local centralOverlayType = require("@luauforge/bundled/hRP").CentralOverlayType
local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/HttpClient")
local url = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/Http").Url

local function decodeEmail(p2)
	local emailAddress = if typeof(p2) == "table" then p2.emailAddress else nil

	if typeof(emailAddress) ~= "string" or emailAddress == "" then
		emailAddress = nil
	end

	return {
		emailAddress = emailAddress,
		verified = typeof(p2) == "table" and (p2.verified == true or p2.verified == "true")
	}
end

local function openEmailVerificationForPurchase(callback, p2)
	return HttpClient.asPromise(HttpClient.fetch({
		network = p2,
		method = "GET",
		url = `{url.ACCOUNT_SETTINGS_URL}v1/email`,
		analyticsKey = "accountsettings.v1.email",
		decode = decodeEmail,
		retry = false,
		headers = {}
	})):andThen(function(p3)
		if p3.verified then
			return
		end

		callback(module.Actions.SetCentralOverlay(centralOverlayType.EmailVerificationUpsellOverlay, {
			emailAddress = p3.emailAddress,
			origin = "purchaseWarning"
		}))
	end):catch(function() end)
end

return openEmailVerificationForPurchase
