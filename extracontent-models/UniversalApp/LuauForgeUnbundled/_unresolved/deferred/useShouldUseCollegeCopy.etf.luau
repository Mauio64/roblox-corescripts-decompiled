local module = require("@luauforge/deferred/esG")
local useSignalState = require("@luauforge/deferred/esQ").useSignalState
local module2 = require("@luauforge/deferred/esR")
local module3 = require("@luauforge/deferred/esL")
local localUserIdStore = require("@luauforge/deferred/esS").LocalUserIdStore

local module4 = require("@luauforge/deferred/etg")

local dataStatus = module3.DataStatus

local function useShouldUseCollegeCopy(p2)
	local v5 = useSignalState(localUserIdStore.getCurrentUserId)

	if v5 == "" or p2 == false then
		v5 = nil
	end

	local v6 = module4(false)

	local v7 = module.useMemo(function()
		if v5 == nil then
			return nil
		end

		return (v6.getCollegeCopy(v5))
	end, { v5, v6.getCollegeCopy })

	return useSignalState((module.useMemo(function()
		return module2.createComputed(function(p3): nil | boolean
			if v7 == nil then
				return nil
			end

			local status = v7.status(p3)

			if status == dataStatus.Failed then
				return false
			end

			if status ~= dataStatus.Ready then
				return nil
			end

			local data = v7.data(p3)
			return data ~= nil and data.isCollegeCopy == true
		end)
	end, { v7 })))
end

return useShouldUseCollegeCopy
