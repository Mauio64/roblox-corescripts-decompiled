local fVariable = tonumber(settings():GetFVariable("PercentReportingNetworkProfileAfterStartup"))

local v5 = {}
v5.__index = v5

v5.aggregate = {
	queued = 0,
	nameLookup = 0,
	connect = 0,
	sslHandshake = 0,
	makeRequest = 0,
	receiveResponse = 0
}

function v5.track(p2, data)
	p2.aggregate.queued = p2.aggregate.queued + data.queued

	if data.nameLookup >= 0 then
		p2.aggregate.nameLookup = p2.aggregate.nameLookup + data.nameLookup
	end

	if data.connect >= 0 then
		p2.aggregate.connect = p2.aggregate.connect + data.connect
	end

	if data.sslHandshake >= 0 then
		p2.aggregate.sslHandshake = p2.aggregate.sslHandshake + data.sslHandshake
	end

	if data.makeRequest >= 0 then
		p2.aggregate.makeRequest = p2.aggregate.makeRequest + data.makeRequest
	end

	if data.receiveResponse >= 0 then
		p2.aggregate.receiveResponse = p2.aggregate.receiveResponse + data.receiveResponse
	end
end

function v5.report(p2, callback)
	callback("NetworkProfileDuringStartup", "Queued", p2.aggregate.queued, fVariable)
	callback("NetworkProfileDuringStartup", "NameLookup", p2.aggregate.nameLookup, fVariable)
	callback("NetworkProfileDuringStartup", "Connect", p2.aggregate.connect, fVariable)
	callback("NetworkProfileDuringStartup", "SSLHandshake", p2.aggregate.sslHandshake, fVariable)
	callback("NetworkProfileDuringStartup", "MakeRequest", p2.aggregate.makeRequest, fVariable)
	callback("NetworkProfileDuringStartup", "ReceiveResponse", p2.aggregate.receiveResponse, fVariable)
end

return v5
