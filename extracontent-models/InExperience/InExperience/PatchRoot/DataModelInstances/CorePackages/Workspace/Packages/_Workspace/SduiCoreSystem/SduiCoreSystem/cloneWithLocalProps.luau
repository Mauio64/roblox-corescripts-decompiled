local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local React = require(SduiCoreSystem.Parent.React)

local function cloneWithLocalProps(p, items)
	local props = p.props
	local componentConfig = props.componentConfig

	if not (componentConfig and componentConfig.__isClientBinding) then
		return React.cloneElement(p, items)
	end

	local clone = table.clone(props.extraLocalProps or {})

	for k, item in items do
		clone[k] = item
	end

	return React.cloneElement(p, { extraLocalProps = clone })
end

return cloneWithLocalProps
