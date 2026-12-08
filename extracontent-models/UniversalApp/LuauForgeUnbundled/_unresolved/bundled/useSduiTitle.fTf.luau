local module = require("@luauforge/bundled/fST")
local module2 = require("@luauforge/bundled/fSV")
local module3 = require("@luauforge/bundled/fTg")
local module4 = require("@luauforge/bundled/fTd")

local getSduiApiStore = module2.getSduiApiStore

local signal = module3.createSignal(nil)

local function useSduiTitle(p2, p3)
	local v5 = module.useCallback(function(p4)
		if p2 then
			return (getSduiApiStore().getTitle(p2, p4, p3))
		end

		return (signal(p4))
	end, { p2, p3 })
	return module4.useSignalState(v5)
end

return useSduiTitle
