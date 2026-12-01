local parent = script:FindFirstAncestor("Groups").Parent
local React = require(parent.React)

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
