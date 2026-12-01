local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local calculateAdjacentStepValue = require(Foundation.Components.InternalSlider.calculateAdjacentStepValue)
local formatInputSliderValue = require(script.Parent.formatInputSliderValue)

local Services = require(Foundation.Utility.Wrappers.Services)

local OnChangeCallbackReason = require(Foundation.Enums.OnChangeCallbackReason)

local SliderStepDirection = require(Foundation.Components.InternalSlider.SliderStepDirection)

local function parseTypedValue(p: string)
	local v = tonumber(p)

	return if v == v then v else nil
end

local function getArrowKeyDirection(keyCode) -- 1 equivalent call inferred from this helper
	if keyCode == Enum.KeyCode.Up then
		return SliderStepDirection.Increment
	end

	if keyCode == Enum.KeyCode.Down then
		return SliderStepDirection.Decrement
	end

	return nil
end

local function useTypedValueSteps(data)
	local v = React.useCallback(function(p, p2)
		local v = data.getValue()
		local text

		if p.Text ~= formatInputSliderValue(v) then
			text = tonumber(p.Text)

			if text ~= text then
				text = nil
			end
		end

		if text then
			v = math.clamp(text, data.range.Min, data.range.Max)
		end

		local v2

		if data.step then
			v2 = calculateAdjacentStepValue(v, p2, data.range, data.step)
		else
			local v3

			if p2 == SliderStepDirection.Increment then
				v3 = data.defaultStep
			else
				v3 = -data.defaultStep
			end

			v2 = math.clamp(v + v3, data.range.Min, data.range.Max)
		end

		local text2 = formatInputSliderValue(v2)
		p.Text = text2
		p.CursorPosition = utf8.len(text2) + 1
		p.SelectionStart = -1
		data.changeValue(v2, OnChangeCallbackReason.Keyboard)
	end, { data.getValue, data.changeValue, data.range, data.step, data.defaultStep })

	React.useEffect(function()
		if data.isTyping and not data.isDisabled then
			local inputBeganConnection = Services.UserInputService.InputBegan:Connect(function(input)
				local arrowKeyDirection = getArrowKeyDirection(input.KeyCode) -- inferred equivalent call
				local current = data.textBoxRef.current

				if arrowKeyDirection ~= nil and current ~= nil and current:IsFocused() then
					v(current, arrowKeyDirection)
				end
			end)
			return function()
				inputBeganConnection:Disconnect()
			end
		end
	end, { data.isTyping, data.isDisabled, data.textBoxRef, v })
end

return useTypedValueSteps
