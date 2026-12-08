local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local parent = ChatUIPrimitives.Parent
local React = require(parent.React)

require(script.Parent.AutocompleteTypes)
local assertUniqueSourceIds = require(script.Parent.assertUniqueSourceIds)
local textBoxRange = require(script.Parent.textBoxRange)
local useAutocompleteKeyboardNavigation = require(script.Parent.useAutocompleteKeyboardNavigation)
local FFlagExpChatAutocompleteRematchOnCursorMove = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteRematchOnCursorMove)
local FFlagExpChatComposerReportFocusAfterPick = require(ChatUIPrimitives.Flags.FFlagExpChatComposerReportFocusAfterPick)
local FFlagExpChatAutocompleteResyncKeyboardOnPick = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteResyncKeyboardOnPick)

local v = {
	activated = false,
	sections = {},
	rows = {},
	selectedIndex = 0,
	keyboardIndex = 0
}

local function nextIndex(p, selectedIndex: number, p2: number) -- 2 equivalent calls inferred from this helper
	if p == Enum.KeyCode.Up then
		if selectedIndex <= 0 then
			return 1
		end

		if selectedIndex == 1 then
			return p2
		end

		return selectedIndex - 1
	else
		if p ~= Enum.KeyCode.Down then
			return nil
		end

		local v2 = selectedIndex + 1
		return if p2 < v2 then 1 else v2
	end
end

local function indexSources(current) -- 1 equivalent call inferred from this helper
	local sourcesById = {}

	if current == nil then
		return sourcesById
	end

	assertUniqueSourceIds(current.sources)

	for _, source in current.sources do
		sourcesById[source.id] = source
	end

	return sourcesById
end

local function releaseForWrite(current): boolean -- 2 equivalent calls inferred from this helper
	if not current:IsFocused() then
		return false
	end

	current:ReleaseFocus()
	return true
end

local function capResults(list, p: number) -- 1 equivalent call inferred from this helper
	if #list <= p then
		return list
	end

	local result = {}

	for i = 1, p do
		result[i] = list[i]
	end

	return result
end

local function useAutocompleteSources(p, current, p2, current2)
	local state, setState = React.useState(v)
	local ref = React.useRef(state)
	ref.current = state

	local ref2 = React.useRef(nil)
	local ref3 = React.useRef({})
	local ref4 = React.useRef(current)
	local ref5 = React.useRef(0)
	local ref6 = React.useRef("")
	local ref7 = React.useRef(false)
	local ref8 = React.useRef(0)
	local ref9 = React.useRef(0)
	local ref10 = React.useRef(current2)
	ref10.current = current2

	local function reportRefocus(current3) -- 3 equivalent calls inferred from this helper
		local current4 = ref10.current

		if current4 ~= nil and current3:IsFocused() then
			current4()
		end
	end

	local function readCursor() -- 4 equivalent calls inferred from this helper
		local current3 = p.current

		if current3 ~= nil then
			local cursor = textBoxRange.readCursor(current3)

			if cursor ~= nil then
				return cursor
			end
		end

		return ref5.current
	end

	local function restoreFocus(p3: number?, flag: boolean?) -- 7 equivalent calls inferred from this helper
		task.defer(function()
			ref7.current = false

			if FFlagExpChatAutocompleteRematchOnCursorMove then
				ref8.current = 0
			end

			local current3 = p.current

			if current3 == nil then
				return
			end

			current3:CaptureFocus()

			if p3 ~= nil then
				textBoxRange.placeCursor(current3, p3)
			end

			if FFlagExpChatComposerReportFocusAfterPick or FFlagExpChatAutocompleteResyncKeyboardOnPick and flag then
				reportRefocus(current3) -- inferred equivalent call
			end
		end)
	end

	local function commitRow(p3: number): boolean
		local current3 = ref.current
		local row = current3.rows[p3]
		local current4 = p.current

		if row == nil or current4 == nil then
			ref7.current = true
			restoreFocus(nil) -- inferred equivalent call
			return false
		else
			local section = current3.sections[row.sectionIndex]
			local v2 = ref3.current[row.sourceId]

			if section == nil or v2 == nil then
				ref7.current = true
				restoreFocus(nil) -- inferred equivalent call
				return false
			else
				local v3 = v2.select(row.item)

				if v3 == nil then
					restoreFocus(readCursor(), nil) -- inferred equivalent call
					return true
				elseif v3.kind == "insert" then
					ref7.current = true
					local v4

					if FFlagExpChatAutocompleteResyncKeyboardOnPick then
						v4 = releaseForWrite(current4) -- inferred equivalent call
					end

					local splice, v5 = textBoxRange.splice(
						current4,
						section.replaceStart,
						section.replaceFinish,
						v3.text
					)

					if splice then
						setState(v)
					end

					restoreFocus(v5, v4) -- inferred equivalent call
					return splice == true
				else
					if v3.kind == "sendDraft" then
						local current5 = ref2.current
						local onAction

						if current5 ~= nil then
							onAction = current5.onAction
						end

						if onAction ~= nil and onAction(v3) then
							ref7.current = true
							current4.Text = ""
							setState(v)
							restoreFocus(1) -- inferred equivalent call
							return true
						end
					end

					restoreFocus(readCursor(), nil) -- inferred equivalent call
					return true
				end
			end
		end
	end

	local v2 = React.useCallback(function(p3: string)
		if ref7.current then
			return
		end

		local current3 = ref2.current

		if current3 == nil then
			return
		end

		if utf8.len(p3) == nil then
			if ref.current.activated then
				setState(v)
			end
		else
			local cursor = readCursor() -- inferred equivalent call
			local current4 = p.current

			if current4 ~= nil then
				for _, source in current3.sources do
					if source.matchCompletion == nil then
						continue
					end

					local matchCompletion = source.matchCompletion(p3, cursor)

					if matchCompletion == nil then
						continue
					end

					ref7.current = true
					local v2

					if FFlagExpChatAutocompleteResyncKeyboardOnPick then
						v2 = releaseForWrite(current4) -- inferred equivalent call
					end

					local splice, v3 = textBoxRange.splice(
						current4,
						matchCompletion.replaceStart,
						matchCompletion.replaceFinish,
						matchCompletion.replacement
					)

					if splice then
						if ref.current.activated then
							setState(v)
						end

						restoreFocus(v3, v2) -- inferred equivalent call
						return
					end

					ref7.current = false

					if v2 then
						current4:CaptureFocus()
						reportRefocus(current4) -- inferred equivalent call
					end
				end
			end

			local sections = {}
			local rows = {}

			for _, source in current3.sources do
				local matchTrigger = source.matchTrigger(p3, cursor)

				if matchTrigger == nil then
					continue
				end

				local v2 = source.maxResults == nil and 20 or source.maxResults
				local results = capResults(source.search(matchTrigger.query), v2) -- inferred equivalent call

				if not (#results > 0) then
					continue
				end

				table.insert(sections, {
					sourceId = source.id,
					results = results,
					replaceStart = matchTrigger.replaceStart,
					replaceFinish = matchTrigger.replaceFinish
				})

				local sectionIndex = #sections

				for k, v3 in results do
					table.insert(rows, {
						sourceId = source.id,
						item = v3,
						sectionIndex = sectionIndex,
						rowIndex = k
					})
				end
			end

			if #rows > 0 then
				setState({
					activated = true,
					sections = sections,
					rows = rows,
					selectedIndex = 0,
					keyboardIndex = 0
				})
			elseif ref.current.activated then
				setState(v)
			end
		end
	end, {})

	React.useEffect(function()
		local current3 = p.current

		if current3 == nil or current == nil then
			return
		end

		local cursorPositionChangedConnection = current3:GetPropertyChangedSignal("CursorPosition"):Connect(function()
			local cursor = textBoxRange.readCursor(current3)

			if cursor ~= nil then
				ref5.current = cursor

				if FFlagExpChatAutocompleteRematchOnCursorMove and os.clock() <= ref8.current then
					ref8.current = 0

					if current3:IsFocused() and current3.Text == ref6.current and cursor ~= ref9.current then
						v2(current3.Text)
					end
				end
			end
		end)
		return function()
			cursorPositionChangedConnection:Disconnect()
		end
	end, { p.current, current })

	local v3 = React.useCallback(function(p3)
		local current3 = ref.current

		if not current3.activated or #current3.rows == 0 then
			return
		end

		if p3 == Enum.KeyCode.Escape then
			setState(v)

			if FFlagExpChatAutocompleteRematchOnCursorMove then
				ref8.current = 0
			end

			local current4 = p.current
			local current5 = ref5.current
			task.defer(function()
				if current4 then
					current4:CaptureFocus()
					textBoxRange.placeCursor(current4, current5)

					if FFlagExpChatComposerReportFocusAfterPick then
						reportRefocus(current4) -- inferred equivalent call
					end
				end
			end)
		else
			if nextIndex(p3, current3.selectedIndex, #current3.rows) == nil then -- inferred equivalent call
				return
			end

			setState(function(data)
				local v3 = nextIndex(p3, data.selectedIndex, #data.rows) -- inferred equivalent call

				if v3 == nil then
					return data
				end

				return {
					activated = data.activated,
					sections = data.sections,
					rows = data.rows,
					selectedIndex = v3,
					keyboardIndex = v3
				}
			end)
		end
	end, {})

	local v4 = state.activated and #state.rows > 0

	if current == nil then
		v3 = nil
	end

	useAutocompleteKeyboardNavigation(v4, v3, p2)

	React.useEffect(function()
		local current3 = ref2.current

		if current3 == nil then
			return
		end

		local flag = false
		local v5 = {}

		for _, source in current3.sources do
			if source.subscribe ~= nil then
				table.insert(v5, (source.subscribe(function()
					if flag then
						return
					end

					v2(ref6.current)
				end)))
			end
		end

		local current4 = p.current
		local current5

		if current4 == nil then
			current5 = ref6.current
		else
			current5 = current4.Text
		end

		ref6.current = current5
		v2(current5)
		return function()
			flag = true

			for _, v6 in v5 do
				v6()
			end

			setState(v)
		end
	end, { current, v2 })

	local onTextChanged = React.useCallback(function(current3: string)
		ref6.current = current3

		if FFlagExpChatAutocompleteRematchOnCursorMove and not ref7.current then
			ref8.current = os.clock() + 0.5
			ref9.current = readCursor() -- inferred equivalent call
		end

		v2(current3)
	end, { v2 })

	local commitSelection = React.useCallback(function(p3: number)
		commitRow(p3)
	end, {})

	local interceptSend = React.useCallback(function(_, flag: boolean)
		if not flag then
			return false
		end

		local current3 = ref.current

		if current3.activated and #current3.rows ~= 0 and not (current3.selectedIndex < 1) then
			return commitRow(current3.selectedIndex)
		end

		return false
	end, {})

	local dismiss = React.useCallback(function()
		setState(v)
	end, {})

	local setSelectedIndex = React.useCallback(function(value: number)
		setState(function(data)
			return {
				activated = data.activated,
				sections = data.sections,
				rows = data.rows,
				selectedIndex = math.clamp(value, 1, (math.max(1, #data.rows))),
				keyboardIndex = data.keyboardIndex
			}
		end)
	end, {})

	local renderEntry = React.useCallback(function(p3, flag: boolean)
		local v5 = ref3.current[p3.sourceId]

		if v5 == nil then
			return nil
		end

		return v5.renderEntry(p3.item, flag)
	end, {})
	local current3 = indexSources(current) -- inferred equivalent call

	if ref4.current ~= current then
		ref4.current = current

		if state.activated then
			setState(v)
		end
	end

	ref2.current = current
	ref3.current = current3

	return {
		isOpen = state.activated and #state.rows > 0,
		results = state.rows,
		selectedIndex = state.selectedIndex,
		keyboardIndex = state.keyboardIndex,
		renderEntry = renderEntry,
		onTextChanged = onTextChanged,
		setSelectedIndex = setSelectedIndex,
		commitSelection = commitSelection,
		interceptSend = interceptSend,
		dismiss = dismiss
	}
end

return useAutocompleteSources
