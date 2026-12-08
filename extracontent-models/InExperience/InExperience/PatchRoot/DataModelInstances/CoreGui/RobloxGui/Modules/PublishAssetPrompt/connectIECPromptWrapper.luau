local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local parent = script.Parent
local GetIECPublishPromptStore = require(parent.Stores.GetIECPublishPromptStore)

require(parent.Stores.GetIECPublishPromptStore.createIECPublishPromptStore)

local function IECPromptWrapper(props)
	local v = useSignalState(props.getMappedProps)
	return React.createElement(props.component, Cryo.Dictionary.union(props.componentProps, v))
end

local function renderConnection(props)
	return React.createElement(IECPromptWrapper, {
		component = props.component,
		getMappedProps = props.getMappedProps,
		componentProps = props.props
	})
end

local function connectIECPromptWrapper(callback)
	return function(component)
		local extended = React.PureComponent:extend("IECPromptWrapper(" .. tostring(component) .. ")")
		extended.component = component
		extended.render = renderConnection
		extended.getMappedProps = Signals.createComputed(function(p)
			return callback(GetIECPublishPromptStore(false), p)
		end, Cryo.Dictionary.equals)

		return extended
	end
end

return connectIECPromptWrapper
