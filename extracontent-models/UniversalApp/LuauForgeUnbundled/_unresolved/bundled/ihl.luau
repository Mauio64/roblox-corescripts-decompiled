local module = require("@luauforge/bundled/igU")
local module2 = require("@luauforge/bundled/igT")
local module3 = require("@luauforge/bundled/ihm")
require("@luauforge/bundled/igM")
local module4 = require("@luauforge/bundled/igL")
local module5 = require("@luauforge/bundled/igK")
require("@luauforge/bundled/igO")
require("@luauforge/bundled/igN")

return function(p2)
	local v5 = module.useContext(module2)
	local activationFrameworkState = v5.activationFrameworkState
	local dispatch = v5.dispatch
	local namespace = activationFrameworkState.namespace
	return module.useCallback(function(p3, p4)
		local v6 = module3(
			namespace,
			activationFrameworkState.currentState,
			activationFrameworkState.payloadTable,
			p3,
			activationFrameworkState.history,
			p4
		)

		if v6 == nil then
			activationFrameworkState.onClose()
			return
		end

		if v6.state == module4.Complete then
			activationFrameworkState.onWorkflowComplete(activationFrameworkState.payloadTable)
			return
		end

		dispatch({
			type = module5.SetActivationFrameworkState,
			data = {
				currentState = v6.state,
				availableActions = v6.availableActions,
				history = v6.history
			}
		})

		p2.navigate(v6.state)
	end, {
		p2,
		activationFrameworkState.currentState,
		activationFrameworkState.payloadTable,
		dispatch
	})
end
