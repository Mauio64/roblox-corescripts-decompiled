local HttpService = game:GetService("HttpService")

local parent = script:FindFirstAncestor("VrCommon").Parent

local HttpClient = require(parent.HttpClient)
require(parent.LuauPolyfill)
local Http = require(parent.Http)
local Url = Http.Url

local function getClientAssertion(networkImpl)
	return HttpClient.asPromise(HttpClient.createRequest({
		networkImpl = networkImpl,
		method = "GET",
		url = `{Url.AUTH_URL}v1/client-assertion/`,
		analyticsKey = "auth.client-assertion",
		decode = HttpClient.decodeJson(function(p)
			if typeof(p) == "table" then
				return p.clientAssertion
			end

			return nil
		end),
		headers = {}
	}))
end

local function decodeTicket(p)
	local _, v, v2 = HttpClient.decodeJson(function(): boolean
		return true
	end)(p)

	if v ~= nil then
		return nil, v, v2
	end

	local rbxauthenticationticket

	if p.headers then
		rbxauthenticationticket = p.headers["rbx-authentication-ticket"]
	end

	if typeof(rbxauthenticationticket) == "string" and rbxauthenticationticket ~= "" then
		return rbxauthenticationticket, nil, nil
	end

	return nil, "missing authentication ticket", p.statusCode
end

local function fetchAuthTicket(p)
	local networkImpl = p or HttpClient.createRequestInternalNetwork()
	return getClientAssertion(networkImpl):catch(function(): nil
		return nil
	end):andThen(function(clientAssertion: string?)
		return HttpClient.asPromise(HttpClient.createRequest({
			networkImpl = networkImpl,
			method = "POST",
			url = `{Url.AUTH_URL}v1/authentication-ticket/`,
			body = not clientAssertion and "{}" or HttpService:JSONEncode({
				clientAssertion = clientAssertion
			}),
			encode = HttpClient.encodeRaw("application/json"),
			analyticsKey = "auth.authentication-ticket",
			decode = decodeTicket,
			headers = {}
		}))
	end)
end

return fetchAuthTicket
