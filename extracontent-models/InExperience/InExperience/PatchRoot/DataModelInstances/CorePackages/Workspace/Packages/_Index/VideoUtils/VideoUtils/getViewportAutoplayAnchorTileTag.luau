local ViewportAutoplayAnchorTileTag = require(script.Parent.ViewportAutoplayAnchorTileTag)

local defineFastInt = game:DefineFastInt("LuaAppVideoAutoplayAnchorTileCount", 2)

local function getViewportAutoplayAnchorTileTag(p: number)
	if p <= defineFastInt then
		return ViewportAutoplayAnchorTileTag
	end

	return nil
end

return getViewportAutoplayAnchorTileTag
