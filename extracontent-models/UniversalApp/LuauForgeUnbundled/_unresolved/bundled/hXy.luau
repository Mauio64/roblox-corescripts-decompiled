local module = require("@luauforge/bundled/hXx")
local module2 = require("@luauforge/bundled/hXw")
local module3 = require("@luauforge/bundled/hXz")
require("@luauforge/bundled/hXu")

require("@luauforge/bundled/hXq")

return function(props)
	local initialActivationWorkflowState = props.initialActivationWorkflowState
	local v5 = {
		namespace = initialActivationWorkflowState.namespace,
		currentState = initialActivationWorkflowState.state,
		payloadTable = initialActivationWorkflowState.payload,
		sessionId = "",
		availableActions = initialActivationWorkflowState.availableActions,
		history = initialActivationWorkflowState.history,
		onClose = props.onClose,
		onWorkflowComplete = props.onWorkflowComplete,
		isLoading = false,
		navigation = {}
	}

	local v6, v7 = module.useReducer(module3, v5)

	return module.createElement(module2.Provider, {
		value = {
			activationFrameworkState = v6,
			dispatch = v7,
			monoDeps = props.monoDeps
		}
	}, props.children)
end
