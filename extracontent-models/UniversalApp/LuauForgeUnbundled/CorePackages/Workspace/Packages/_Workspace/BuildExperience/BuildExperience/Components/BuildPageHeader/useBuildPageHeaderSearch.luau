local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local Motion = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Motion")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local FIntBuildCompactSearchFadeMilliseconds = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FIntBuildCompactSearchFadeMilliseconds")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore/createSearchQueryStore")
local releaseFocusWithin = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/releaseFocusWithin")

local function useBuildPageHeaderSearch(p2)
	local searchQueryStore = p2.searchQueryStore
	local ref = React.useRef(nil)
	local v5 = searchQueryStore.useIsSearchActive()
	local v6 = p2.isCompact and v5
	local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
	local v7, v8 = Motion.useMotion({
		progress = v6 and 1 or 0
	})

	React.useEffect(function()
		if not v5 then
			releaseFocusWithin(ref.current)
		end
	end, { v5 })

	local ref2 = React.useRef(p2.isCompact)
	ref2.current = p2.isCompact

	React.useEffect(function()
		return function()
			if ref2.current then
				searchQueryStore.endSearch()
			else
				searchQueryStore.setIsSearchActive(false)
			end
		end
	end, { searchQueryStore })

	React.useEffect(function()
		v8(Motion.createState({
			progress = v6 and 1 or 0
		}, {
			default = Motion.transition({
				duration = reducedMotion and 0 or FIntBuildCompactSearchFadeMilliseconds / 1000,
				easingStyle = Enum.EasingStyle.Quad
			})
		}))
	end, { v8, v6, reducedMotion })

	return { isCompactSearchOpen = v6, fadeProgress = v7.progress, headerRef = ref }
end

return useBuildPageHeaderSearch
