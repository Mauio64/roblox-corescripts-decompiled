local module = require("@luauforge/bundled/gze")
local url = require("@luauforge/bundled/gzf").Url
local getAppFeaturePolicies = require("@luauforge/bundled/gzg").getAppFeaturePolicies

local module2 = require("@luauforge/bundled/gzh")

local module3 = require("@luauforge/bundled/gzi")
local module4 = require("@luauforge/bundled/gyZ")
local module5 = require("@luauforge/bundled/gzj")
local module6 = require("@luauforge/bundled/gzm")
local module7 = require("@luauforge/bundled/gzb")

local v5 = { Invalidated = true, Abandoned = true }

local defineFastString = game:DefineFastString("ExternalIdentityGoogleProviderId", "1581220258196741")

local defineFastString2 = game:DefineFastString("ExternalIdentityAppleProviderId", "129176487952242")

local defineFastString3 = game:DefineFastString(
	"ExternalIdentityDesktopBrowserPostAuthenticationIntentId",
	"app-auth-ticket-deeplink-redirect"
)

local v6 = { google = defineFastString, apple = defineFastString2 }

local function send(p2)
	return module.asPromise(p2)
end

local function appleUsesBrowserSignInPolicy()
	return getAppFeaturePolicies().getExternalIdentityAppleUsesBrowserSignIn()
end

local function pioneerAppPlaceId()
	local pioneerInfo = require("@luauforge/bundled/gzo").PioneerInfo

	if pioneerInfo.isPioneerApp() then
		return pioneerInfo.getPioneerRootPlaceId()
	end

	return nil
end

local function create(p2, p3, data)
	local v7 = p2 or module.createRequestInternalNetwork()
	local v8 = p3 or url.AUTH_URL
	local v9

	if data and data.enableAppleBrowserSignIn ~= nil then
		v9 = data.enableAppleBrowserSignIn
	else
		v9 = module2
	end

	local v10

	if data and data.enableEppPasskeyRequired ~= nil then
		v10 = data.enableEppPasskeyRequired
	else
		v10 = module7
	end

	local appleUsesBrowserSignIn = data and data.appleUsesBrowserSignIn or appleUsesBrowserSignInPolicy

	local usesBrowserSignIn = data and data.usesBrowserSignIn
	local pioneerPlaceId = data and data.pioneerPlaceId or pioneerAppPlaceId
	local withChallengeHandling = data and data.withChallengeHandling
	local v11 = withChallengeHandling ~= nil
	local v12 = if withChallengeHandling then withChallengeHandling(v7) else v7

	local v13 = {
		requestNonce = function(p4)
			return send(module.createRequest({
				networkImpl = v7,
				method = "POST",
				url = `{v8}v1/external/{v6[p4]}/sso/native/nonce`,
				analyticsKey = `external-identity.{p4}.nonce`,
				decode = module.decodeJson(function(p5)
					return p5.nonce
				end)
			}))
		end,
		exchangeIdToken = function(p4, p5)
			local v13 = module4

			if v13 then
				v13 = not (p5 == nil) and p5.supportsLinkCandidate == true
			end

			return send(module.createRequest({
				networkImpl = v12,
				method = "POST",
				url = `{v8}v1/external/access`,
				body = {
					authenticationProof = p4,
					identityProviderPlatformType = "Web",
					postAuthenticationIntentId = "app-auth-ticket",
					supportsLinkCandidate = v13 and true or nil,
					supportsChallenge = v11 and true or nil
				},
				analyticsKey = "external-identity.access",
				decode = function(data2)
					if
						v11
						and data2.statusCode == 403
						and data2.headers ~= nil
						and data2.headers["rblx-challenge-id"] ~= nil
					then
						local challengeErrorKind = data2.challengeErrorKind

						if challengeErrorKind == nil or not v5[challengeErrorKind] then
							return nil, "challenge failed", -2
						end

						return nil, "challenge not completed", -1
					else
						if v10 and data2.statusCode >= 400 then
							local v14, v15, v16 = module.decodeLegacyJson(function(): boolean
								return true
							end)(data2)

							if v16 == 48 then
								return nil, v15, 48
							end
						end

						local v14, v15, v16 = module.decodeJson(function(): boolean
							return true
						end)(data2)

						if v15 ~= nil then
							return nil, v15, v16
						end

						local v17 = v13
							and module5.parseAccessLinkCandidate(module6.fromHttpResponse(data2))

						if v17 then
							return { linkCandidateTokenId = v17 }, nil, nil
						end

						local rbxauthenticationticket = if data2.headers then data2.headers["rbx-authentication-ticket"] else nil

						if rbxauthenticationticket then
							return rbxauthenticationticket, nil, nil
						end

						return nil, "missing authentication ticket", data2.statusCode
					end
				end
			}))
		end,
		browserStartUrl = function(p4)
			local v13 = not (usesBrowserSignIn == nil) and usesBrowserSignIn(p4)
			local v14

			if v13 then
				v14 = v13
			else
				v14 = v9

				if v14 then
					v14 = p4 == "apple" and appleUsesBrowserSignIn()
				end
			end

			if not v14 then
				return nil
			end

			local v16 = `{v8}v1/external/{v6[p4]}/sso/oauth/init?postAuthenticationIntentId={not v13 and "app-auth-ticket-deeplink-redirect" or defineFastString3}`
			local v17 = if data and data.sendPioneerPlaceId ~= nil then data.sendPioneerPlaceId else module3

			if v17 and not v13 then
				local v18 = pioneerPlaceId()

				if v18 ~= nil then
					v16 ..= `&pioneerPlaceId={string.format("%d", v18)}`
				end
			end

			return v16
		end,
		linkCandidate = 0
	}

	local v14 = if module4 then module5.create(v7, v8) else nil
	v13.linkCandidate = v14
	return v13
end

return {
	create = create,
	default = create(nil, nil),
	EPP_PASSKEY_REQUIRED_ERROR_CODE = 48,
	ACCESS_CHALLENGE_NOT_COMPLETED_ERROR_CODE = -1,
	ACCESS_CHALLENGE_FAILED_ERROR_CODE = -2
}
