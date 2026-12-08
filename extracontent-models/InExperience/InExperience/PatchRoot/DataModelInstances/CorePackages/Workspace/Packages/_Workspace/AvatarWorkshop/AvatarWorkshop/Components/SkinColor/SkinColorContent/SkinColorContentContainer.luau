local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)

require(script.Parent.SkinColorContentTypes)
local SkinColorContentView = require(script.Parent.SkinColorContentView)
local useSkinColorContentViewModel = require(script.Parent.useSkinColorContentViewModel)

local function SkinColorContentContainer(p)
	local v = useSkinColorContentViewModel(p)
	return React.createElement(SkinColorContentView, v)
end

return SkinColorContentContainer
