local useSchoolsEntrySource = require("@luauforge/deferred/fiw").useSchoolsEntrySource

local useSchoolVerificationFlowOptional = require("@luauforge/deferred/etJ").useSchoolVerificationFlowOptional
local module = require("@luauforge/deferred/fiu")
require("@luauforge/deferred/etK")
local module2 = require("@luauforge/deferred/etL")

local function useSchoolsAnalytics()
	local v5 = useSchoolsEntrySource()

	local v6 = if module2 then useSchoolVerificationFlowOptional() else nil

	return module(v5, v6)
end

return useSchoolsAnalytics
