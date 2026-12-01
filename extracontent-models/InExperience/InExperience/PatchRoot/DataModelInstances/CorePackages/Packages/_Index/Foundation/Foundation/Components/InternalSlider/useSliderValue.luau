local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

require(Foundation.Components.Types)
local useBindable = require(Foundation.Utility.useBindable)

local SliderType = require(Foundation.Enums.SliderType)

require(script.Parent.useSliderThumbs)

local function useSliderValue(data, range: NumberRange, p: string)
	local v = data.type == SliderType.Range
	local singleValue = useBindable(data.type == SliderType.Range and 0 or data.value)
	local v2

	if data.type == SliderType.Range then
		v2 = data.value
	else
		v2 = NumberRange.new(0)
	end

	local v3 = useBindable(v2)

	return {
		thumbs = React.useMemo(function()
			if v then
				return {
					{
						value = v3:map(function(range2: NumberRange)
							return range2.Min
						end),
						testId = `{p}--min`
					},
					{
						value = v3:map(function(range2: NumberRange)
							return range2.Max
						end),
						testId = `{p}--max`
					}
				}
			end

			return {
				{
					value = singleValue:map(function(value: number)
						return (math.clamp(value, range.Min, range.Max))
					end),
					testId = `{p}--thumb`
				}
			}
		end, { v, v3, singleValue, range.Min, range.Max, p }),
		onValueChanged = React.useCallback(function(p2: number, p3: number)
			if data.type == SliderType.Range then
				if data.onValueChanged then
					local value = v3:getValue()
					local onValueChanged = data.onValueChanged
					local v4

					if p2 == 1 then
						v4 = NumberRange.new(p3, value.Max)
					else
						v4 = NumberRange.new(value.Min, p3)
					end

					onValueChanged(v4)
				end
			elseif data.onValueChanged then
				data.onValueChanged(p3)
			end
		end, { data.type, data.onValueChanged, v3 }),
		singleValue = singleValue
	}
end

return useSliderValue
