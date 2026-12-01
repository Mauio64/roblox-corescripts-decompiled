local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")

local function useOnChange(current, callback)
	local ref = React.useRef(current)
	React.useEffect(function()
		if current ~= ref.current then
			ref.current = current
			callback()
		end
	end, { current, callback })
end

return useOnChange
