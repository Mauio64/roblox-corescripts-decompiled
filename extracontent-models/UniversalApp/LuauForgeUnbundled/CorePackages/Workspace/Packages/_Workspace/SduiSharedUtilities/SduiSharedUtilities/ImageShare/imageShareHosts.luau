local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/Promise")
local screenshotInFlight = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiSharedUtilities/SduiSharedUtilities/ImageShare/screenshotInFlight")

local v5 = {}

local v6 = false

return {
	isImageShareInProgress = function()
		return v6 or screenshotInFlight.isInFlight()
	end,
	registerHost = function(p2, p3)
		local v7 = v5[p2]

		if v7 == nil then
			v7 = {}
			v5[p2] = v7
		end

		table.insert(v7, p3)

		return function()
			local index = table.find(v7, p3)

			if index ~= nil then
				table.remove(v7, index)
			end

			if #v7 == 0 and v5[p2] == v7 then
				v5[p2] = nil
			end
		end
	end,
	requestTemplateImage = function(p2, p3, p4)
		if v6 or screenshotInFlight.isInFlight() then
			return Promise.reject("An image share is already in progress")
		end

		local v7 = v5[p2]
		local v8 = if v7 ~= nil then v7[#v7] else nil

		if v8 == nil then
			return Promise.reject(`No PageEntryImageShare is mounted for {p2}`)
		end

		v6 = true
		local success, result

		if p4 == nil then
			success, result = pcall(v8, p3)
		else
			success, result = pcall(v8, p3, p4)
		end

		local flag = false
		local function release()
			if flag then
				return
			end

			flag = true
			v6 = false
		end

		if success and typeof(result) == "table" and typeof(result.andThen) == "function" then
			return Promise.new(function(callback, callback2)
				local v9 = result

				if typeof(v9.getStatus) == "function" then
					local success2, result2 = pcall(v9.getStatus, v9)

					if success2 and result2 == Promise.Status.Cancelled then
						if not flag then
							flag = true
							v6 = false
						end

						callback2("PageEntryImageShare was cancelled")
						return
					end
				end

				local success2, result2 = pcall(v9.andThen, v9, function(p5)
					if not flag then
						flag = true
						v6 = false
					end

					callback(p5)
				end, function(p5)
					if not flag then
						flag = true
						v6 = false
					end

					callback2(p5)
				end)

				if success2 then
					if typeof(result2) == "table" then
						if typeof(result2.catch) == "function" then
							pcall(result2.catch, result2, function() end)
						end

						if typeof(result2.finally) == "function" then
							pcall(result2.finally, result2, function()
								if not flag then
									if not flag then
										flag = true
										v6 = false
									end

									callback2("PageEntryImageShare was cancelled")
								end
							end)
						end
					end
				else
					if not flag then
						flag = true
						v6 = false
					end

					callback2(result2)
				end
			end)
		end

		if not flag then
			flag = true
			v6 = false
		end

		return Promise.reject(success and "PageEntryImageShare host did not return a promise" or result)
	end
}
