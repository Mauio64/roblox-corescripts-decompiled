local module = require("@luauforge/bundled/eaA")

local function createLazyRefs()
	return (setmetatable({}, {
		__index = function(p2, p3)
			local ref = module.createRef()
			rawset(p2, p3, ref)
			return ref
		end
	}))
end

local function useLazyRefs()
	local ref = module.useRef(nil)

	if ref.current == nil then
		ref.current = createLazyRefs()
	end

	return ref.current
end

return useLazyRefs
