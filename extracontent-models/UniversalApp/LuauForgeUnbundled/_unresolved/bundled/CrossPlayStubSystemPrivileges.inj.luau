local module = require("@luauforge/bundled/imP")
local crossPlayCapabilities = require("@luauforge/bundled/imT").Enum.CrossPlayCapabilities
local module2 = require("@luauforge/bundled/ink")
local module3 = require("@luauforge/bundled/inh")

local privilegeCheckResults = module2.PrivilegeCheckResults

local function CrossPlayStubSystemPrivileges(options)
	return module3((module.Dictionary.join(options or {}, {
		[crossPlayCapabilities.CrossPlatform] = {
			CanJoinGame = true,
			PrivilegeCheckResult = privilegeCheckResults.NO_ISSUE,
			Success = true
		}
	})))
end

return CrossPlayStubSystemPrivileges
