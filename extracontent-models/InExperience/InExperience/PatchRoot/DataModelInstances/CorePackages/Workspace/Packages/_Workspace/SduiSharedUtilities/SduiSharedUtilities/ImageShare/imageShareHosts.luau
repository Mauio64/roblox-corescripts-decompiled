local parent = script:FindFirstAncestor("SduiSharedUtilities").Parent

local Promise = require(parent.Promise)
local screenshotInFlight = require(script.Parent.screenshotInFlight)

local v = {}

local v2 = false

local function isImageShareInProgress() -- 1 equivalent call inferred from this helper
	return v2 or screenshotInFlight.isInFlight()
end

local ImageShareHosts = {}
ImageShareHosts.isImageShareInProgress = isImageShareInProgress

function ImageShareHosts.registerHost(p: string, callback)
	local v3 = v[p]

	if v3 == nil then
		v3 = {}
		v[p] = v3
	end

	table.insert(v3, callback)

	return function()
		local index = table.find(v3, callback)

		if index ~= nil then
			table.remove(v3, index)
		end

		if #v3 == 0 and v[p] == v3 then
			v[p] = nil
		end
	end
end

function ImageShareHosts.requestTemplateImage(p: string, p2: string, p3)
	if isImageShareInProgress() then -- inferred equivalent call
		return Promise.reject("An image share is already in progress")
	end

	local v3 = v[p]
	local v4

	if v3 ~= nil then
		v4 = v3[#v3]
	end

	if v4 == nil then
		return Promise.reject(`No PageEntryImageShare is mounted for {p}`)
	end

	v2 = true
	local success, result

	if p3 == nil then
		success, result = pcall(v4, p2)
	else
		success, result = pcall(v4, p2, p3)
	end

	local flag = false
	local function release() -- 6 equivalent calls inferred from this helper
		if flag then
			return
		end

		flag = true
		v2 = false
	end

	if success and typeof(result) == "table" and typeof(result.andThen) == "function" then
		return Promise.new(function(callback, callback2)
			local v5 = result

			if typeof(v5.getStatus) == "function" then
				local success2, result2 = pcall(v5.getStatus, v5)

				if success2 and result2 == Promise.Status.Cancelled then
					release() -- inferred equivalent call
					callback2("PageEntryImageShare was cancelled")
					return
				end
			end

			local success2, result2 = pcall(v5.andThen, v5, function(p4)
				release() -- inferred equivalent call
				callback(p4)
			end, function(p4)
				release() -- inferred equivalent call
				callback2(p4)
			end)

			if success2 then
				if typeof(result2) == "table" then
					if typeof(result2.catch) == "function" then
						pcall(result2.catch, result2, function() end)
					end

					if typeof(result2.finally) == "function" then
						pcall(result2.finally, result2, function()
							if not flag then
								release() -- inferred equivalent call
								callback2("PageEntryImageShare was cancelled")
							end
						end)
					end
				end
			else
				release() -- inferred equivalent call
				callback2(result2)
			end
		end)
	end

	release() -- inferred equivalent call
	return Promise.reject(success and "PageEntryImageShare host did not return a promise" or result)
end

return ImageShareHosts
