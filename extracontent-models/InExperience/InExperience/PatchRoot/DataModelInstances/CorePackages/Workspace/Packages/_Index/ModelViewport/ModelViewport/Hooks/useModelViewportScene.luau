local ModelViewport = script:FindFirstAncestor("ModelViewport")
local parent = ModelViewport.Parent

local React = require(parent.React)

require(ModelViewport.Types)

local function useModelViewportScene()
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(nil)
	local ref4 = React.useRef(nil)

	return React.useMemo(function()
		return { viewportFrame = ref, worldModel = ref2, camera = ref3, onSceneChanged = ref4 }
	end, { ref, ref2, ref3, ref4 })
end

return useModelViewportScene
