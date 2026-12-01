local parent = script:FindFirstAncestor("SplitPane").Parent

local React = require(parent.React)
local Responsive = require(parent.Responsive)
local RoactUtils = require(parent.RoactUtils)
local useIsTvRemoteDevice = RoactUtils.Hooks.useIsTvRemoteDevice

local SharedFlags = require(parent.SharedFlags)
local FFlagSplitPaneMicroGamepadPointerControls = SharedFlags.FFlagSplitPaneMicroGamepadPointerControls

local SplitPaneEducationalTourSteps = require(script.Parent.SplitPaneEducationalTourSteps)
local getSplitPaneEducationalTourVideoAssetId = require(script.Parent.getSplitPaneEducationalTourVideoAssetId)

local function getPreloadAssetIds(flag: boolean)
	local preloadAssetIds = {}
	local set = {}
	local function add(p: string) -- 2 equivalent calls inferred from this helper
		if not set[p] then
			set[p] = true
			table.insert(preloadAssetIds, p)
		end
	end

	for k, splitPaneEducationalTourStep in SplitPaneEducationalTourSteps do
		add(getSplitPaneEducationalTourVideoAssetId(splitPaneEducationalTourStep, flag, false)) -- inferred equivalent call

		if k == 1 then
			add(getSplitPaneEducationalTourVideoAssetId(splitPaneEducationalTourStep, flag, true)) -- inferred equivalent call
		end
	end

	return preloadAssetIds
end

local function useSplitPaneEducationalTourVideoPreload(flag: boolean, p)
	local v

	if FFlagSplitPaneMicroGamepadPointerControls then
		v = useIsTvRemoteDevice()
	else
		v = false
	end

	local v2

	if Responsive.usePreferredInput() == Responsive.Input.Directional then
		v2 = not v
	else
		v2 = false
	end

	local ref = React.useRef(false)

	React.useEffect(function()
		if not flag or ref.current then
			return
		end

		ref.current = true

		local v3 = p or game:GetService("ContentProvider")
		local preloadAssetIds = getPreloadAssetIds(v2)
		task.spawn(function()
			pcall(function()
				v3:PreloadAsync(preloadAssetIds)
			end)
		end)
	end, { flag, v2, p })
end

return useSplitPaneEducationalTourVideoPreload
