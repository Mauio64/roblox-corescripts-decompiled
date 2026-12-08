local module = require("@luauforge/bundled/fQC")
local module2 = require("@luauforge/bundled/fWO")

local module3 = require("@luauforge/bundled/fQG")

local christmas2026s = {}

if module and module2 then
	table.insert(christmas2026s, module3.Christmas2026)
end

return christmas2026s
