local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local SignalsReact = require(parent.SignalsReact)

local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local SkinColorSwatches = require(AvatarWorkshop.Constants.SkinColorSwatches)
local SkinColorSliderUtils = require(AvatarWorkshop.Components.SkinColor.SkinColorSliderUtils)
local BodyPartColors = require(AvatarWorkshop.Utils.BodyPartColors)
require(script.Parent.SkinColorContentTypes)

local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState

local defaultRangeStructs = SkinColorSliderUtils.getDefaultRangeStructs()

local fallbackSkinColorSelection, sliderValue = SkinColorSliderUtils.getFallbackSkinColorSelection(defaultRangeStructs)

local function findSelection(color: Color3?)
	if color == nil then
		return { rangeId = fallbackSkinColorSelection, sliderValue = sliderValue }
	end

	local rangeAndSliderValueForColor3, sliderValue2 = SkinColorSliderUtils.findRangeAndSliderValueForColor3(
		color,
		defaultRangeStructs
	)
	return { rangeId = rangeAndSliderValueForColor3, sliderValue = sliderValue2 }
end

local function useSkinColorContentViewModel(p)
	local v = useTokens()
	local bodyParts = p.bodyParts

	local v2 = useSignalState(getAvatarStateStore)
	local v3 = useSignalState(v2.getHumanoidDescription)
	local v4 = useSignalState(getUiStateStore)
	local lastMeasuredGridWidth = useSignalState(v4.getLastMeasuredGridWidth)
	local current

	if v3 then
		current = BodyPartColors.getColor(v3, bodyParts[1])
	else
		current = nil
	end

	local current2

	if current then
		current2 = current:ToHex()
	else
		current2 = nil
	end

	local state, setState = React.useState(function()
		return findSelection(current)
	end)

	local ref = React.useRef(current2)

	local ref2 = React.useRef(current)
	ref2.current = current
	React.useEffect(function()
		if current2 ~= ref.current then
			ref.current = current2
			setState(findSelection(ref2.current))
		end
	end, { current2 })

	local rangeId = state.rangeId

	local v5 = React.useCallback(function(p2: string?, p3: number)
		local v5

		if p2 then
			v5 = SkinColorSliderUtils.getRangeById(p2, defaultRangeStructs)
		end

		if v5 == nil then
			return
		end

		local colorAtValueInRange = SkinColorSliderUtils.getColorAtValueInRange(v5, p3)
		ref.current = colorAtValueInRange:ToHex()
		v2.setBodyPartColors(bodyParts, colorAtValueInRange)
	end, { v2, bodyParts })

	local colorSequence = React.useMemo(function()
		if rangeId == nil then
			return nil
		end

		local rangeById = SkinColorSliderUtils.getRangeById(rangeId, defaultRangeStructs)

		if rangeById == nil then
			return nil
		end

		return SkinColorSliderUtils.rangeToColorSequence(rangeById)
	end, { rangeId })

	local swatchItems = React.useMemo(function()
		local result = table.create(#SkinColorSwatches)

		for _, skinColorSwatch in SkinColorSwatches do
			local swatchDisplayColorForRangeId = SkinColorSliderUtils.getSwatchDisplayColorForRangeId(
				skinColorSwatch.rangeId,
				defaultRangeStructs
			)

			if swatchDisplayColorForRangeId ~= nil then
				table.insert(result, {
					id = skinColorSwatch.id,
					color = swatchDisplayColorForRangeId,
					isSelected = rangeId == skinColorSwatch.rangeId,
					onActivated = function()
						setState({ rangeId = skinColorSwatch.rangeId, sliderValue = 0.5 })
						v5(skinColorSwatch.rangeId, 0.5)
					end
				})
			end
		end

		return result
	end, { rangeId, v5 })

	local onSliderValueChanged = React.useCallback(function(sliderValue2: number)
		setState({ rangeId = rangeId, sliderValue = sliderValue2 })
	end, { rangeId })

	local onSliderDragEnded = React.useCallback(function(p2: number)
		v5(rangeId, p2)
	end, { rangeId, v5 })

	return {
		swatchItems = swatchItems,
		fallbackNumColumns = 6,
		minItemWidth = v.Size.Size_1600,
		minColumns = 3,
		lastMeasuredGridWidth = lastMeasuredGridWidth,
		onGridWidthChanged = v4.setLastMeasuredGridWidth,
		columnGap = v.Gap.Medium,
		rowGap = v.Gap.Medium,
		sliderValue = state.sliderValue,
		colorSequence = colorSequence,
		onSliderValueChanged = onSliderValueChanged,
		onSliderDragEnded = onSliderDragEnded
	}
end

return useSkinColorContentViewModel
