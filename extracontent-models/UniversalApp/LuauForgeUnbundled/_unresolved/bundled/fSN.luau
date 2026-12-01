local HttpService = game:GetService("HttpService")

local module = require("@luauforge/bundled/fSO")
local url = require("@luauforge/bundled/fSM").Url
require("@luauforge/bundled/fSM")
local default = require("@luauforge/bundled/fSP").default

local module2 = require("@luauforge/bundled/fSL")

local module3 = require("@luauforge/bundled/fSQ")

local getFFlagEnableAffiliateLinksQualifiedSignUpTracking = require("@luauforge/bundled/fSU").GetFFlagEnableAffiliateLinksQualifiedSignUpTracking

local v5 = {}

function v5.attribute(callback, p2, p3, p4)
	if getFFlagEnableAffiliateLinksQualifiedSignUpTracking() then
		return module.new(function(callback2)
			local jsonEncode = HttpService:JSONEncode({
				linkId = p2,
				referralUrl = p3,
				linkType = p4
			})

			callback(string.format("%saffiliate-links/v1/events/qualified-signup", url.APIS_URL), "POST", {
				postBody = jsonEncode
			}):await()
			callback2()
		end)
	end

	return module.resolve()
end

function v5.attributeJoinLink(p2, p3, p4)
	return module.new(function(callback)
		local v6, v7 = module2.resolveReferralCode(p2, p4):await()

		if v6 then
			v5.attribute(p2, v7.responseBody.linkId, p3, v7.responseBody.linkType):await()
		else
			default:logRobloxTelemetryCounter(module3.AttributeJoinLinkFailureCounter)
		end

		callback()
	end)
end

return v5
