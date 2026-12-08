local parent = script:FindFirstAncestor("Groups").Parent
local React = require(parent.React)
local Signals = require(parent.Signals)

local function useFocusSignal(flag: boolean?)
	local v = React.useState(function()
		local signal, set = Signals.createSignal(flag ~= false)
		return { get = signal, set = set }
	end)

	React.useEffect(function()
		v.set(flag ~= false)
	end, { flag, v })
	return v.get
end

return useFocusSignal
