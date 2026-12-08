local HttpService = game:GetService("HttpService")

local module = require("@luauforge/bundled/gze")

require("@luauforge/bundled/gzk")
local module2 = require("@luauforge/bundled/gzl")
local module3 = require("@luauforge/bundled/gzm")
local module4 = require("@luauforge/bundled/gzn")

local function decodeRaw(p2)
	return module3.fromHttpResponse(p2), nil, nil
end

local function parseLoadResult(p2)
	local v5 = typeof(p2.body) ~= "table" and {} or p2.body

	if not module3.isSuccess(p2) or typeof(v5.userIds) ~= "table" then
		return {
			ok = false,
			expired = module3.getError(p2) == module2.InvalidOrExpiredLinkCandidate
		}
	end

	local userIds = {}

	for i, userId in ipairs(v5.userIds) do
		if typeof(userId) == "number" and userId > 0 and userId % 1 == 0 then
			table.insert(userIds, userId)
		end
	end

	if #userIds == 0 then
		return { ok = false, expired = true }
	end

	local email = v5.email

	if typeof(email) ~= "string" or email == "" then
		email = nil
	end

	return { ok = true, userIds = userIds, email = email }
end

return {
	create = function(p2, p3)
		return {
			getLinkCandidate = function(p4)
				return module.asPromise(module.createRequest({
					networkImpl = p2,
					method = "GET",
					url = `{p3}v1/external/link-candidate?linkCandidateTokenId={HttpService:UrlEncode(p4)}`,
					analyticsKey = "external-identity.link-candidate",
					decode = decodeRaw
				})):andThen(parseLoadResult, function()
					return { ok = false, expired = false }
				end)
			end,
			confirmLinkCandidate = function(data)
				local createNew = data.createNew == true
				local asPromise = module.asPromise
				local createRequest = module.createRequest
				local v5 = {
					networkImpl = p2,
					method = "POST",
					url = `{p3}v1/external/link-candidate/confirm`,
					body = 0,
					analyticsKey = "external-identity.link-candidate.confirm",
					decode = 0
				}
				local v6 = {
					linkCandidateTokenId = data.linkCandidateTokenId,
					userId = 0,
					createNew = 0,
					stepUp = 0
				}
				local v7 = if not createNew then data.userId else nil
				v6.userId = v7
				v6.createNew = createNew
				local v8 = if not createNew then data.stepUp else nil
				v6.stepUp = v8
				v5.body = v6

				v5.decode = decodeRaw
				return asPromise(createRequest(v5)):andThen(function(p4)
					return module4(p4, createNew)
				end, function()
					return { kind = "unknown" }
				end)
			end
		}
	end,
	parseAccessLinkCandidate = function(p2)
		if not module3.isSuccess(p2) or typeof(p2.body) ~= "table" then
			return nil
		end

		local body = p2.body
		local linkCandidateTokenId = body.linkCandidateTokenId

		if
			body.outcome == "LinkCandidate"
			and typeof(linkCandidateTokenId) == "string"
			and linkCandidateTokenId ~= ""
		then
			return linkCandidateTokenId
		end

		return nil
	end
}
