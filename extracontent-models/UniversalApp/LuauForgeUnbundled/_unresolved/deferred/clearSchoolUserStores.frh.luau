local module = require("@luauforge/deferred/eCV")
local module2 = require("@luauforge/deferred/fri")
local module3 = require("@luauforge/deferred/eDi")
local module4 = require("@luauforge/deferred/frn")
local module5 = require("@luauforge/deferred/eDp")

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
