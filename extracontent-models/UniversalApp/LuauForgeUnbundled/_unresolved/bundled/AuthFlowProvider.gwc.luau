local module = require("@luauforge/bundled/gwd")

local module2 = require("@luauforge/bundled/gwb")
require("@luauforge/bundled/gwa")

local function AuthFlowProvider(props)
	if props.page == module2.LoginV2 then
		local loginV2Container = require("@luauforge/bundled/gwe").Components.LoginV2Container
		return module.createElement(loginV2Container, {
			monoDeps = props.environment,
			isVisible = props.isVisible
		})
	end

	warn(`AuthFlowProvider received unsupported page '{props.page}'`)
	return nil
end

return AuthFlowProvider
