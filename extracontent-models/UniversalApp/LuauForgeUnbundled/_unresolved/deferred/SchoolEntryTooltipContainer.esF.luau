local module = require("@luauforge/deferred/esG")
local useNavigationFocus = require("@luauforge/deferred/esH").useNavigationFocus

local module2 = require("@luauforge/deferred/esI")
local module3 = require("@luauforge/deferred/esK")
local module4 = require("@luauforge/deferred/ete")
local module5 = require("@luauforge/deferred/etf")
local module6 = require("@luauforge/deferred/etk")
local module7 = require("@luauforge/deferred/etn")

local defineFastInt = game:DefineFastInt("SchoolEntryTooltipDurationSeconds", 3)

local function SchoolEntryTooltipContainer(props)
	module4()
	local v5 = useNavigationFocus()
	local v6, v7 = module3()
	local v8 = props.occludingOverlayType ~= nil

	if not v5 then
		v6 = nil
	end

	local v9 = if module7 then module5(v6 == module2.SchoolEntryTooltipVariant.FeatureAvailable) else nil

	local v10 = v6 == nil or v8

	local v11 = module7
		and v6 == module2.SchoolEntryTooltipVariant.FeatureAvailable
		and v9 == nil
		and true
		or v10

	module.useImperativeHandle(props.dismissTooltipRef, function()
		return v7
	end, { v7 })

	module.useEffect(function()
		if v11 then
			return
		end

		local thread = task.delay(defineFastInt, v7)
		return function()
			task.cancel(thread)
		end
	end, { v6, v7, v11 })

	if v11 then
		return nil
	end

	local createElement = module.createElement
	local v13 = { variant = v6, anchorRef = props.anchorRef, isCollegeCopy = 0 }

	if not module7 then
		v9 = nil
	end

	v13.isCollegeCopy = v9
	return createElement(module6, v13)
end

return SchoolEntryTooltipContainer
