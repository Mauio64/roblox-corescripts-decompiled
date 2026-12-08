local module = require("@luauforge/deferred/eCI")
local useEventCallback = require("@luauforge/deferred/fqN").useEventCallback
local useNavigationFocus = require("@luauforge/deferred/eCJ").useNavigationFocus

require("@luauforge/deferred/fqA")
require("@luauforge/deferred/fqB")
local module2 = require("@luauforge/deferred/fqJ")

local function PageLoadOnFocus(data): nil
	local eventName = data.eventName
	local fields = data.fields
	local isReady = data.isReady ~= false

	local v5 = useNavigationFocus()
	local v6 = module2()

	local v7 = useEventCallback(function()
		v6(eventName, fields)
	end)

	local ref = module.useRef(false)

	module.useEffect(function(): nil
		if not v5 then
			ref.current = false
			return nil
		end

		if isReady and not ref.current then
			ref.current = true
			v7()
		end

		return nil
	end, { v5, isReady, v7 })

	return nil
end

return PageLoadOnFocus
