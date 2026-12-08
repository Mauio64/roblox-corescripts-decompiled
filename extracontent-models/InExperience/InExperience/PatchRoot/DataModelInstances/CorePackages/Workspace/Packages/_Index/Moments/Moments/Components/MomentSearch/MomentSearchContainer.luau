local parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(parent.Foundation)
local React = require(parent.React)
local MomentSearchView = require(script.Parent.MomentSearchView)
local useMomentSearchViewModel = require(script.Parent.useMomentSearchViewModel)

local function MomentSearchContainer(p)
	local v = useMomentSearchViewModel(p)
	return React.createElement(Foundation.View, { tag = "size-full" }, {
		Theme = React.createElement(Foundation.FoundationProvider, {
			colorMode = Foundation.Enums.ColorMode.Dark
		}, {
			Search = React.createElement(MomentSearchView, v)
		})
	})
end

return MomentSearchContainer
