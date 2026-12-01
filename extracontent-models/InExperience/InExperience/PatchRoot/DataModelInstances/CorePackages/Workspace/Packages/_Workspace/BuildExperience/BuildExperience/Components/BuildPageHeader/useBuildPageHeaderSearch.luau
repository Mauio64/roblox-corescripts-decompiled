local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local Motion = require(parent.Motion)
local React = require(parent.React)

local FIntBuildCompactSearchFadeMilliseconds = require(BuildExperience.Flags.FIntBuildCompactSearchFadeMilliseconds)
require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local releaseFocusWithin = require(BuildExperience.utils.releaseFocusWithin)

local function useBuildPageHeaderSearch(p)
	local searchQueryStore = p.searchQueryStore
	local ref = React.useRef(nil)
	local v = searchQueryStore.useIsSearchActive()
	local isCompactSearchOpen = p.isCompact and v
	local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
	local v2, v3 = Motion.useMotion({
		progress = isCompactSearchOpen and 1 or 0
	})

	React.useEffect(function()
		if not v then
			releaseFocusWithin(ref.current)
		end
	end, { v })

	local ref2 = React.useRef(p.isCompact)
	ref2.current = p.isCompact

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
		v3(Motion.createState({
			progress = isCompactSearchOpen and 1 or 0
		}, {
			default = Motion.transition({
				duration = reducedMotion and 0 or FIntBuildCompactSearchFadeMilliseconds / 1000,
				easingStyle = Enum.EasingStyle.Quad
			})
		}))
	end, { v3, isCompactSearchOpen, reducedMotion })

	return {
		isCompactSearchOpen = isCompactSearchOpen,
		fadeProgress = v2.progress,
		headerRef = ref
	}
end

return useBuildPageHeaderSearch
