local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local React = require(parent.React)

local GroupPageFrameContext = require(Groups.Contexts.GroupPageFrameContext)
local GroupPageFrameView = require(script.Parent.GroupPageFrameView)
local useGroupPageFrameViewModel = require(script.Parent.useGroupPageFrameViewModel)

local function GroupPageFrame(p)
	local v = useGroupPageFrameViewModel(p)
	return React.createElement(GroupPageFrameContext.Provider, { value = v.frameContext }, {
		Frame = React.createElement(GroupPageFrameView, v.view)
	})
end

return React.memo(GroupPageFrame)
