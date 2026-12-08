require("@game/CorePackages/Workspace/Packages/_Workspace/SplitPane/Navigation")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/SplitPane/SharedFlags")

local isSupportPaneScreen = require("@game/CorePackages/Workspace/Packages/_Index/SplitPane/SplitPane/Utils/isSupportPaneScreen")

local fFlagEnableSplitPaneStackFallbackFix = SharedFlags.FFlagEnableSplitPaneStackFallbackFix

local function getTopOpaqueScreenIndex(list, p2, p3)
	if not fFlagEnableSplitPaneStackFallbackFix or p3 then
		p3 = not p2
	end

	for i = #list, 1, -1 do
		local item = list[i]

		if p3 and isSupportPaneScreen(item) then
			continue
		end

		local options = item.descriptor.options

		if not (options.transparent or options.overlayEnabled) then
			return i
		end
	end

	return 0
end

return getTopOpaqueScreenIndex
