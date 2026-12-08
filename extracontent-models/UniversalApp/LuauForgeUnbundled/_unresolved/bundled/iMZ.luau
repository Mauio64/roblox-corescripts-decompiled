local HttpService = game:GetService("HttpService")

local module = require("@luauforge/bundled/iMH")
local module2 = require("@luauforge/bundled/iMW")
local url = require("@luauforge/bundled/iMV").Url

require("@luauforge/bundled/iMG")

local frozen = table.freeze({ [7] = true, [8] = true })
local frozen2 = table.freeze({})
local frozen3 = table.freeze({ alreadyApplied = true })

local function readUserFacingMessage(response)
	if type(response) ~= "table" or type(response.responseBody) ~= "string" then
		return nil
	end

	local success, result = pcall(function()
		return HttpService:JSONDecode(response.responseBody)
	end)
	local v5

	if success and type(result) == "table" and type(result.errors) == "table" then
		v5 = result.errors[1]
	end

	local userFacingMessage = if type(v5) == "table" then v5.userFacingMessage else nil

	if type(userFacingMessage) == "string" and userFacingMessage ~= "" then
		return userFacingMessage
	end

	return nil
end

local function toWriteError(data, analyticsKey)
	local response = data.response

	local v5 = if type(response) == "table" then response.statusCode else nil
	return {
		endpointName = analyticsKey,
		statusCode = v5,
		statusMessage = data.errorMessage,
		errorCode = data.responseCode,
		userFacingMessage = readUserFacingMessage(response)
	}
end

local function send(analyticsKey, p2, p3, p4, callback)
	local requestInternalNetwork = module.createRequestInternalNetwork()
	local asPromise = module.asPromise
	local fetch = module.fetch
	local v5 = {
		method = p3,
		url = `{url.GROUPS_URL}{p2}`,
		body = p4,
		network = 0,
		analyticsKey = 0,
		legacy = true,
		decode = 0
	}

	if callback then
		requestInternalNetwork = callback(requestInternalNetwork)
	end

	v5.network = requestInternalNetwork
	v5.analyticsKey = analyticsKey

	function v5.decode(): nil
		return nil
	end

	return asPromise(fetch(v5)):andThen(function()
		return frozen2
	end, function(p5)
		return module2.reject(toWriteError(p5, analyticsKey))
	end)
end

return table.freeze({
	join = function(p2, p3)
		return send("groups.joinCommunity", `v1/groups/{p2}/users`, "POST", {}, p3):catch(function(p4)
			if p4.statusCode == 409 and frozen[p4.errorCode or 0] then
				return frozen3
			end

			return module2.reject(p4)
		end)
	end,
	cancelJoinRequest = function(p2, p3, p4)
		return send(
			"groups.cancelJoinRequest",
			`v1/groups/{p2}/join-requests/users/{p3}`,
			"DELETE",
			nil,
			p4
		)
	end,
	leave = function(p2, p3, p4)
		return send("groups.leaveCommunity", `v1/groups/{p2}/users/{p3}`, "DELETE", nil, p4)
	end,
	claimOwnership = function(p2, p3)
		return send("groups.claimOwnership", `v1/groups/{p2}/claim-ownership`, "POST", {}, p3)
	end,
	makePrimary = function(p2, p3)
		return send("groups.makePrimary", "v1/user/groups/primary", "POST", {
			groupId = tonumber(p2) or p2
		}, p3)
	end,
	removePrimary = function(p2)
		return send("groups.removePrimary", "v1/user/groups/primary", "DELETE", nil, p2)
	end
})
