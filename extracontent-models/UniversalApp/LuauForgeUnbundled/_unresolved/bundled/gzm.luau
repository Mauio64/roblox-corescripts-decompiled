local HttpService = game:GetService("HttpService")

require("@luauforge/bundled/gze")

require("@luauforge/bundled/gzk")

local v5 = { "rblx-challenge-id", "rblx-challenge-type", "rblx-challenge-metadata" }

local function decodeJson(value)
	if typeof(value) == "buffer" then
		value = buffer.tostring(value)
	end

	if typeof(value) ~= "string" or value == "" then
		return nil
	end

	local success, result = pcall(HttpService.JSONDecode, HttpService, value)

	if success then
		return result
	end

	return nil
end

return {
	fromHttpResponse = function(data)
		local headers = {}

		if data.headers then
			for k, header in data.headers do
				headers[string.lower(k)] = header
			end
		end

		local v6 = { statusCode = data.statusCode, body = 0, headers = 0 }
		local responseBody = data.responseBody

		if typeof(responseBody) == "buffer" then
			responseBody = buffer.tostring(responseBody)
		end

		local result

		if typeof(responseBody) == "string" and responseBody ~= "" then
			local success
			success, result = pcall(HttpService.JSONDecode, HttpService, responseBody)

			if not success then
				result = nil
			end
		end

		v6.body = result
		v6.headers = headers
		return v6
	end,
	isSuccess = function(p2): boolean
		return p2.statusCode >= 200 and p2.statusCode < 300
	end,
	getHeader = function(p2, value)
		local header = p2.headers[string.lower(value)]

		if header == nil or header == "" then
			return nil
		end

		return header
	end,
	isChallenge = function(p2): boolean
		if p2.statusCode ~= 403 then
			return false
		end

		for k, v6 in v5 do
			local header = p2.headers[string.lower(v6)]

			if header == nil or header == "" then
				header = nil
			end

			if header == nil then
				return false
			end
		end

		return true
	end,
	getError = function(p2)
		if typeof(p2.body) ~= "table" then
			return nil, nil
		end

		local errors = p2.body.errors

		if typeof(errors) ~= "table" then
			return nil, nil
		end

		local err = errors[1]

		if typeof(err) ~= "table" then
			return nil, nil
		end

		local code = err.code

		if typeof(code) ~= "number" then
			return nil, nil
		end

		local result = err.fieldData

		if typeof(result) == "string" then
			if typeof(result) == "buffer" then
				result = buffer.tostring(result)
			end

			if typeof(result) == "string" and result ~= "" then
				local success
				success, result = pcall(HttpService.JSONDecode, HttpService, result)

				if not success then
					result = nil
				end
			else
				result = nil
			end
		end

		if typeof(result) == "table" then
			return code, result
		end

		return code, nil
	end
}
