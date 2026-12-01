local Foundation = script:FindFirstAncestor("Foundation")

local ControlState = require(Foundation.Enums.ControlState)
require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)
local blendColors = require(Foundation.Utility.blendColors)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local mapBindable = require(Foundation.Utility.mapBindable)

local function getSolidColor(p)
	return mapBindable(p, function(p2)
		return { Color3 = p2.Color3, Transparency = 0 }
	end)
end

local function getStateOverlay(p, p2)
	if p2 ~= ControlState.Hover and p2 ~= ControlState.Pressed and p2 ~= ControlState.SelectedPressed then
		return nil
	end

	local stateLayerStyle = getStateLayerStyle(p, nil, p2)

	if stateLayerStyle.Color3 == nil then
		return nil
	end

	return {
		Color3 = stateLayerStyle.Color3,
		Transparency = stateLayerStyle.Transparency or 0
	}
end

local function getBlendedSurface(p, stateOverlay) -- 1 equivalent call inferred from this helper
	return mapBindable(p, function(p2)
		return blendColors(p2, stateOverlay)
	end)
end

local function getIndicatorRing(p, p2, p3: number?, flag: boolean, flag2: boolean, p4)
	if p3 ~= nil and not flag then
		return p2, nil
	end

	if p3 == nil then
		flag2 = false
	end

	local selected = if flag2 then p.Color.Shift.Shift_200 else p2
	local stateOverlay = getStateOverlay(p, p4)

	if stateOverlay ~= nil then
		selected = getBlendedSurface(selected, stateOverlay) -- inferred equivalent call
	end

	if flag2 then
		return selected, (mapBindable(p2, function(p5)
			return { Color3 = p5.Color3, Transparency = 0 }
		end))
	end

	return selected, nil
end

return getIndicatorRing
