local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local parent = ChatUIPrimitives.Parent
local Cryo = require(parent.Cryo)
local React = require(parent.React)

local internalProviders = require(script.Parent.internalProviders)

local SharedFlags = require(parent.SharedFlags)
local FFlagExpChatAutocompleteOptimization = SharedFlags.FFlagExpChatAutocompleteOptimization

local FFlagExpChatAutocompleteLazyBuild = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteLazyBuild)
local FFlagExpChatMemoizeAutocompleteCallback = require(ChatUIPrimitives.Flags.FFlagExpChatMemoizeAutocompleteCallback)
local FFlagExpChatAutocompleteResyncKeyboardOnPick = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteResyncKeyboardOnPick)

local FFlagExpChatLegacyAutocompleteReportFocusAfterPick = require(ChatUIPrimitives.Flags.FFlagExpChatLegacyAutocompleteReportFocusAfterPick)

local v = {
	activated = false,
	results = {},
	selectedIndex = 0,
	keyboardIndex = 0,
	currentMatch = nil
}

local function spliceInto(current, replaceStart: number, replaceFinish: number, list: string) -- 2 equivalent calls inferred from this helper
	local text = current.Text
	current.Text = string.sub(text, 1, replaceStart - 1) .. list .. string.sub(text, replaceFinish + 1)
	local cursorPosition = replaceStart + #list
	current.CursorPosition = cursorPosition
	return cursorPosition
end

local function releaseForWrite(current): boolean -- 2 equivalent calls inferred from this helper
	if current == nil or not current:IsFocused() then
		return false
	end

	current:ReleaseFocus()
	return true
end

local function useChatAutocompleteEngine(p, p2, current)
	local commands

	if p2 then
		commands = p2.commands
	else
		commands = nil
	end

	local current5 = p2 and p2.emojis and true or false

	local current6 = React.useMemo(function()
		if not (commands or current5) then
			return nil
		end

		if not FFlagExpChatAutocompleteOptimization then
			return internalProviders.buildTrie(commands, current5)
		end

		local emoji

		if current5 and not FFlagExpChatAutocompleteLazyBuild then
			emoji = internalProviders.getEmojiStructure()
		end

		local command

		if commands then
			command = internalProviders.buildCommandTrie(commands)
		end

		return { emoji = emoji, command = command }
	end, { commands or false, current5 })

	local state, setState = React.useState(v)
	local ref = React.useRef(0)
	local ref2 = React.useRef(false)
	local ref3 = React.useRef(state)
	ref3.current = state
	local ref4 = React.useRef(current6)
	ref4.current = current6
	local ref5 = React.useRef(current5)
	ref5.current = current5
	local ref6

	if FFlagExpChatLegacyAutocompleteReportFocusAfterPick or FFlagExpChatAutocompleteResyncKeyboardOnPick then
		ref6 = React.useRef(current)
	else
		ref6 = nil
	end

	if ref6 ~= nil then
		ref6.current = current
	end

	local function reportRefocus(object) -- 5 equivalent calls inferred from this helper
		local current2

		if ref6 ~= nil then
			current2 = ref6.current
		end

		if current2 ~= nil and object:IsFocused() then
			current2()
		end
	end

	local function recaptureAfterWrite(current2, flag: boolean, cursorPosition: number?) -- 2 equivalent calls inferred from this helper
		current2:CaptureFocus()

		if flag and cursorPosition ~= nil then
			current2.CursorPosition = cursorPosition
		end

		if flag or FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
			reportRefocus(current2) -- inferred equivalent call
		end
	end

	local v2 = "ChatAutocompleteSink_" .. tostring(p)

	React.useEffect(function()
		local current2 = p.current

		if current2 and p2 then
			local cursorPositionChangedConnection = current2:GetPropertyChangedSignal("CursorPosition"):Connect(function()
				local cursorPosition = current2.CursorPosition

				if cursorPosition >= 0 then
					ref.current = cursorPosition
				end
			end)
			return function()
				cursorPositionChangedConnection:Disconnect()
			end
		end
	end, { p.current, p2 })

	local function spliceResultImpl(p3: number)
		local current2 = ref3.current
		local result = current2.results[p3]
		local current3 = p.current
		local currentMatch = current2.currentMatch

		if not (result and current3 and currentMatch) then
			return nil
		end

		local v3 = spliceInto( -- inferred equivalent call
			current3,
			currentMatch.replaceStart,
			currentMatch.replaceFinish,
			internalProviders.formatReplacement(result)
		)
		setState(v)
		return v3
	end

	if FFlagExpChatMemoizeAutocompleteCallback then
		spliceResultImpl = React.useCallback(spliceResultImpl, { p })
	end

	local function commitSelectionImpl(p3: number)
		ref2.current = true

		if FFlagExpChatAutocompleteResyncKeyboardOnPick then
			local v3 = releaseForWrite(p.current) -- inferred equivalent call
			local cursorPosition = spliceResultImpl(p3)
			task.defer(function()
				ref2.current = false
				local current2 = p.current

				if current2 then
					recaptureAfterWrite(current2, v3, cursorPosition) -- inferred equivalent call
				end
			end)
		else
			spliceResultImpl(p3)
			task.defer(function()
				ref2.current = false
				local current2 = p.current

				if current2 then
					current2:CaptureFocus()

					if FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
						reportRefocus(current2) -- inferred equivalent call
					end
				end
			end)
		end
	end

	if FFlagExpChatMemoizeAutocompleteCallback then
		commitSelectionImpl = React.useCallback(commitSelectionImpl, { spliceResultImpl, p })
	end

	React.useEffect(function()
		if not p2 then
			return
		end

		local inputBeganConnection = UserInputService.InputBegan:Connect(function(input)
			local current2 = ref3.current

			if not current2.activated or #current2.results == 0 then
				return
			end

			if input.KeyCode == Enum.KeyCode.Up then
				setState(function(data)
					local v3

					if data.selectedIndex <= 0 then
						v3 = 1
					elseif data.selectedIndex == 1 then
						v3 = #data.results
					else
						v3 = data.selectedIndex - 1
					end

					return {
						activated = data.activated,
						results = data.results,
						selectedIndex = v3,
						keyboardIndex = v3,
						currentMatch = data.currentMatch
					}
				end)
			elseif input.KeyCode == Enum.KeyCode.Down then
				setState(function(data)
					local v3 = data.selectedIndex + 1
					local v4 = #data.results < v3 and 1 or v3

					return {
						activated = data.activated,
						results = data.results,
						selectedIndex = v4,
						keyboardIndex = v4,
						currentMatch = data.currentMatch
					}
				end)
			elseif input.KeyCode == Enum.KeyCode.Escape then
				setState(v)
				local current3 = p.current
				task.defer(function()
					if current3 then
						current3:CaptureFocus()
						current3.CursorPosition = ref.current

						if FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
							reportRefocus(current3) -- inferred equivalent call
						end
					end
				end)
			end
		end)
		return function()
			inputBeganConnection:Disconnect()
		end
	end, { p2 })

	React.useEffect(function()
		if not state.activated or #state.results == 0 then
			return
		end

		ContextActionService:BindCoreAction(v2, function()
			return Enum.ContextActionResult.Sink
		end, false, Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Escape)
		return function()
			ContextActionService:UnbindCoreAction(v2)
		end
	end, { state.activated, #state.results })

	local onTextChanged = React.useCallback(function(p3: string)
		if ref2.current then
			return
		end

		local current2 = ref4.current

		if not current2 then
			return
		end

		local current3 = p.current
		local v3

		if current3 and current3.CursorPosition >= 0 then
			v3 = current3.CursorPosition
		else
			v3 = ref.current
		end

		if ref5.current and current3 then
			local matchColonCompletion = internalProviders.matchColonCompletion(p3, v3)

			if matchColonCompletion and FFlagExpChatAutocompleteResyncKeyboardOnPick then
				ref2.current = true
				local v4 = releaseForWrite(current3) -- inferred equivalent call
				local cursorPosition = spliceInto( -- inferred equivalent call
					current3,
					matchColonCompletion.replaceStart,
					matchColonCompletion.replaceFinish,
					matchColonCompletion.replacement
				)
				task.defer(function()
					ref2.current = false
					local current4 = p.current

					if current4 then
						recaptureAfterWrite(current4, v4, cursorPosition) -- inferred equivalent call
					end
				end)

				if ref3.current.activated then
					setState(v)
				end

				return
			elseif matchColonCompletion then
				ref2.current = true
				local replaceStart = matchColonCompletion.replaceStart
				local replaceFinish = matchColonCompletion.replaceFinish
				local replacement = matchColonCompletion.replacement
				local text = current3.Text
				current3.Text = string.sub(text, 1, replaceStart - 1) .. replacement .. string.sub(text, replaceFinish + 1)
				current3.CursorPosition = replaceStart + #replacement

				task.defer(function()
					ref2.current = false
					local current4 = p.current

					if current4 then
						current4:CaptureFocus()

						if FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
							reportRefocus(current4) -- inferred equivalent call
						end
					end
				end)

				if ref3.current.activated then
					setState(v)
				end

				return
			end
		end

		local matchTrigger = internalProviders.matchTrigger(p3, v3)

		if matchTrigger then
			if
				FFlagExpChatAutocompleteOptimization
				and FFlagExpChatAutocompleteLazyBuild
				and ref5.current
				and not current2.emoji
				and string.sub(matchTrigger.query, 1, 1) == ":"
			then
				current2.emoji = internalProviders.getEmojiStructure()
			end

			local results

			if FFlagExpChatAutocompleteOptimization then
				results = internalProviders.searchStructures(current2, matchTrigger.query)
			else
				results = internalProviders.search(current2, matchTrigger.query)
			end

			if #results > 20 then
				results = Cryo.List.getRange(results, 1, 20)
			end

			setState({
				activated = #results > 0,
				results = results,
				selectedIndex = 0,
				keyboardIndex = 0,
				currentMatch = matchTrigger
			})
		elseif ref3.current.activated then
			setState(v)
		end
	end, {})

	local useCallback = React.useCallback
	local function fn(object, flag: boolean): boolean
		if not flag then
			return false
		end

		local current2 = ref3.current

		if not current2.activated or #current2.results == 0 or current2.selectedIndex < 1 then
			return false
		end

		ref2.current = true
		spliceResultImpl(current2.selectedIndex)
		task.defer(function()
			ref2.current = false

			if object then
				object:CaptureFocus()

				if FFlagExpChatLegacyAutocompleteReportFocusAfterPick then
					reportRefocus(object) -- inferred equivalent call
				end
			end
		end)
		return true
	end

	local v3

	if FFlagExpChatMemoizeAutocompleteCallback then
		v3 = spliceResultImpl
	end

	local interceptSend = useCallback(fn, { v3 })

	local dismiss = React.useCallback(function()
		setState(v)
	end, {})

	local setSelectedIndex = React.useCallback(function(value: number)
		setState(function(data)
			return {
				activated = data.activated,
				results = data.results,
				selectedIndex = math.clamp(value, 1, (math.max(1, #data.results))),
				keyboardIndex = data.keyboardIndex,
				currentMatch = data.currentMatch
			}
		end)
	end, {})

	return {
		isOpen = state.activated and #state.results > 0,
		results = state.results,
		selectedIndex = state.selectedIndex,
		keyboardIndex = state.keyboardIndex,
		renderEntry = internalProviders.renderEntry,
		onTextChanged = onTextChanged,
		setSelectedIndex = setSelectedIndex,
		commitSelection = commitSelectionImpl,
		interceptSend = interceptSend,
		dismiss = dismiss
	}
end

return useChatAutocompleteEngine
