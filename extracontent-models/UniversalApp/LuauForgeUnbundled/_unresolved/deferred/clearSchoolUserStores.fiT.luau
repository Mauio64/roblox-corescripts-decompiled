local module = require("@luauforge/deferred/esT")
local module2 = require("@luauforge/deferred/fiU")
local module3 = require("@luauforge/deferred/etg")
local module4 = require("@luauforge/deferred/fiZ")
local module5 = require("@luauforge/deferred/etn")

local function clearSchoolUserStores()
	module(false).clear()

	if module4 then
		module2(false).clear()
	end

	if module5 then
		module3(false).clear()
	end
end

return clearSchoolUserStores
