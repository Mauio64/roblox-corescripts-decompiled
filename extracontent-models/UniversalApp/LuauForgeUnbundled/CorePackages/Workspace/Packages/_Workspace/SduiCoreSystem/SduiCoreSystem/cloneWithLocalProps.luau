local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiCoreSystem/React")

local function cloneWithLocalProps(p2, items)
	local props = p2.props
	local componentConfig = props.componentConfig

	if not (componentConfig and componentConfig.__isClientBinding) then
		return React.cloneElement(p2, items)
	end

	local clone = table.clone(props.extraLocalProps or {})

	for k, item in items do
		clone[k] = item
	end

	return React.cloneElement(p2, { extraLocalProps = clone })
end

return cloneWithLocalProps
