local module = require("@luauforge/bundled/idi")
local crossPlayCapabilities = require("@luauforge/bundled/idm").Enum.CrossPlayCapabilities
local module2 = require("@luauforge/bundled/idD")
local module3 = require("@luauforge/bundled/idA")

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
