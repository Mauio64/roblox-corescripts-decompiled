local parent = script:FindFirstAncestor("SplitPane").Parent

require(parent.Navigation)
local SharedFlags = require(parent.SharedFlags)

local isSupportPaneScreen = require(script.Parent.isSupportPaneScreen)

local FFlagEnableSplitPaneStackFallbackFix = SharedFlags.FFlagEnableSplitPaneStackFallbackFix

local function getTopOpaqueScreenIndex(list, flag: boolean, flag2: boolean)
	if not FFlagEnableSplitPaneStackFallbackFix or flag2 then
		flag2 = not flag
	end

	for i = #list, 1, -1 do
		local item = list[i]

		if flag2 and isSupportPaneScreen(item) then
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
