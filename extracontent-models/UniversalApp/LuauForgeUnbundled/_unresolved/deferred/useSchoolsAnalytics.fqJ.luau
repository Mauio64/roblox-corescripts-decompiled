local useSchoolsEntrySource = require("@luauforge/deferred/fqK").useSchoolsEntrySource

local useSchoolVerificationFlowOptional = require("@luauforge/deferred/eDL").useSchoolVerificationFlowOptional
local module = require("@luauforge/deferred/fqI")
require("@luauforge/deferred/eDM")
local module2 = require("@luauforge/deferred/eDN")

local function useSchoolsAnalytics()
	local v5 = useSchoolsEntrySource()

	local v6 = if module2 then useSchoolVerificationFlowOptional() else nil

	return module(v5, v6)
end

return useSchoolsAnalytics
