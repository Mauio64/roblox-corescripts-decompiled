local module = require("@luauforge/bundled/inn")

local module2 = require("@luauforge/bundled/imP")
local module3 = require("@luauforge/bundled/inp")
local crossPlayCapabilities = require("@luauforge/bundled/imT").Enum.CrossPlayCapabilities
local privilegeCodes = require("@luauforge/bundled/ink").PrivilegeCodes

local function getPlatformPrivilegeSettings(options)
	local joined = module2.List.join({ crossPlayCapabilities.CrossPlatform }, options or {})

	return module3.new(function(callback, callback2)
		local success, result = pcall(function()
			return module2.List.foldLeft(joined, function(p2, p3)
				return module2.Dictionary.join(p2, {
					[p3] = module:BeginCheckXboxPrivilege(privilegeCodes[p3])
				})
			end, {})
		end)

		if success then
			callback(result)
		else
			callback2(result)
		end
	end)
end

return getPlatformPrivilegeSettings
