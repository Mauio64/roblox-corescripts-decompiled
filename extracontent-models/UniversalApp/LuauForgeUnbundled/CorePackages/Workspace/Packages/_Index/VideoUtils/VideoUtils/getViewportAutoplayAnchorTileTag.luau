local ViewportAutoplayAnchorTileTag = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayAnchorTileTag")

local defineFastInt = game:DefineFastInt("LuaAppVideoAutoplayAnchorTileCount", 2)

local function getViewportAutoplayAnchorTileTag(p2)
	if p2 <= defineFastInt then
		return ViewportAutoplayAnchorTileTag
	end

	return nil
end

return getViewportAutoplayAnchorTileTag
