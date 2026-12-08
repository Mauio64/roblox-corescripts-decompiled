local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local MomentSearchView = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchView")
local useMomentSearchViewModel = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/useMomentSearchViewModel")

local function MomentSearchContainer(p2)
	local v5 = useMomentSearchViewModel(p2)
	return React.createElement(Foundation.View, { tag = "size-full" }, {
		Theme = React.createElement(
			Foundation.FoundationProvider,
			{ colorMode = Foundation.Enums.ColorMode.Dark },
			{
				Search = React.createElement(MomentSearchView, v5)
			}
		)
	})
end

return MomentSearchContainer
