local module = require("@luauforge/deferred/eCI")
local useSignalState = require("@luauforge/deferred/eCS").useSignalState
local module2 = require("@luauforge/deferred/eCT")
local module3 = require("@luauforge/deferred/eCN")
local localUserIdStore = require("@luauforge/deferred/eCU").LocalUserIdStore

local module4 = require("@luauforge/deferred/eCV")
require("@luauforge/deferred/eCL")

local dataStatus = module3.DataStatus

local function useVerifiedSchool(p2)
	local v5 = useSignalState(localUserIdStore.getCurrentUserId)

	if v5 == "" or p2 == false then
		v5 = nil
	end

	local v6 = module4(false)

	local v7 = module.useMemo(function()
		if v5 == nil then
			return nil
		end

		return (v6.getVerifiedSchool(v5))
	end, { v5 })

	local v8 = module.useMemo(function()
		return module2.createComputed(function(p3)
			if v7 then
				return (v7.status(p3))
			end

			return dataStatus.NotReady
		end)
	end, { v7 })

	local v9 = module.useMemo(function()
		return module2.createComputed(function(p3)
			local v10 = if v7 then v7.data(p3) else nil

			if v10 then
				return v10.school
			end

			return nil
		end)
	end, { v7 })

	local v10 = module.useMemo(function()
		return module2.createComputed(function(p3): boolean
			local v11 = if v7 then v7.data(p3) else nil

			if v11 then
				return v11.isLocked == true
			end

			return false
		end)
	end, { v7 })

	return {
		status = useSignalState(v8),
		school = useSignalState(v9),
		isLocked = useSignalState(v10)
	}
end

return useVerifiedSchool
