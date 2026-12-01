local parent = script:FindFirstAncestor("SearchResults").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local SignalsReact = require(parent.SignalsReact)
local RoactGamepad = require(parent.RoactGamepad)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useUiStatus = SduiSharedUtilities.useUiStatus
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore

local getSearchAutocompleteConfigKey = require(script.Parent.getSearchAutocompleteConfigKey)
local getTopmostFocusableDescendant = require(script.Parent.getTopmostFocusableDescendant)
local SearchAutocompleteSurface = require(script.Parent.SearchAutocompleteSurface)

local useTokens = Foundation.Hooks.useTokens

local function getDisplayedPrefix(current: string, prefix: string, p: string?, flag: boolean) -- 1 equivalent call inferred from this helper
	if prefix == "" then
		return ""
	end

	if current == "" or p == "Error" or p == "Resolved" and not flag then
		return prefix
	end

	return current
end

local function SduiSearchAutocomplete(props, callback)
	local v = useTokens()
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(nil)
	local state3, setState3 = React.useState(0)
	local ref = React.useRef(nil)
	local searchAutocompleteConfigKey = getSearchAutocompleteConfigKey(props.prefix)
	local v2 = useUiStatus(searchAutocompleteConfigKey)

	local v3 = React.useCallback(function(p)
		local data, v3 = getSduiApiStore().getData(searchAutocompleteConfigKey)
		data.data(p)
		data.status(p)
		return v3
	end, { searchAutocompleteConfigKey })

	SignalsReact.useSignalState(v3)
	local _, v4 = getSduiApiStore().getData(searchAutocompleteConfigKey)
	local ref2 = React.useRef("")

	ref2.current = getDisplayedPrefix(ref2.current, props.prefix, v2, v4) -- inferred equivalent call
	local current = ref2.current

	React.useEffect(function()
		if state == nil then
			return
		end

		local v5 = {}
		local v6 = nil
		local nextSelectionUp = nil
		local flag = false
		local v7 = false

		local function unlinkRow() -- 2 equivalent calls inferred from this helper
			if v6 then
				v6.NextSelectionUp = nextSelectionUp
				v6 = nil
				nextSelectionUp = nil
			end
		end
		local function updateFocusable()
			flag = false
			local topmostFocusableDescendant = getTopmostFocusableDescendant(state)

			if v6 ~= topmostFocusableDescendant then
				unlinkRow() -- inferred equivalent call

				if topmostFocusableDescendant then
					v6 = topmostFocusableDescendant
					nextSelectionUp = topmostFocusableDescendant.NextSelectionUp
				end
			end

			if topmostFocusableDescendant then
				local nextSelectionUp2

				if props.nextSelectionUp then
					nextSelectionUp2 = props.nextSelectionUp.current
				end

				topmostFocusableDescendant.NextSelectionUp = nextSelectionUp2
			end

			ref.current = topmostFocusableDescendant

			if typeof(callback) == "function" then
				callback(topmostFocusableDescendant)
			elseif typeof(callback) == "table" then
				callback.current = topmostFocusableDescendant
			end
		end
		local function requestUpdate() -- 2 equivalent calls inferred from this helper
			if flag then
				return
			end

			flag = true
			task.defer(function()
				if not v7 and flag then
					updateFocusable()
				end
			end)
		end
		local function trackRow(guiObject)
			if guiObject:IsA("GuiObject") and not v5[guiObject] then
				v5[guiObject] = {
					guiObject.AncestryChanged:Connect(requestUpdate),
					guiObject:GetPropertyChangedSignal("Selectable"):Connect(requestUpdate),
					guiObject:GetPropertyChangedSignal("Visible"):Connect(requestUpdate),
					guiObject:GetPropertyChangedSignal("AbsolutePosition"):Connect(requestUpdate)
				}
			end
		end
		local function untrackRow(p) -- 2 equivalent calls inferred from this helper
			local v8 = v5[p]

			if v8 then
				for _, connection in v8 do
					connection:Disconnect()
				end

				v5[p] = nil
			end
		end
		local function updateContentHeight() -- 1 equivalent call inferred from this helper
			setState3(state.AbsoluteSize.Y)
		end

		for _, descendant in state:GetDescendants() do
			trackRow(descendant)
		end

		updateFocusable()
		updateContentHeight() -- inferred equivalent call
		local descendantAddedConnection = state.DescendantAdded:Connect(function(descendant)
			trackRow(descendant)
			requestUpdate() -- inferred equivalent call
		end)
		local descendantRemovingConnection = state.DescendantRemoving:Connect(function(descendant)
			untrackRow(descendant) -- inferred equivalent call
			requestUpdate() -- inferred equivalent call
		end)
		local absoluteSizeChangedConnection = state:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateContentHeight)
		return function()
			v7 = true
			descendantAddedConnection:Disconnect()
			descendantRemovingConnection:Disconnect()
			absoluteSizeChangedConnection:Disconnect()

			for k in v5 do
				untrackRow(k) -- inferred equivalent call
			end

			unlinkRow() -- inferred equivalent call
			ref.current = nil

			if typeof(callback) == "function" then
				callback(nil)
			elseif typeof(callback) == "table" then
				callback.current = nil
			end
		end
	end, { state, callback, props.nextSelectionUp })

	React.useEffect(function()
		if state2 == nil or props.onAbsoluteSizeChange == nil then
			return
		end

		local function reportSize() -- 1 equivalent call inferred from this helper
			props.onAbsoluteSizeChange(state2)
		end

		reportSize() -- inferred equivalent call
		local absoluteSizeChangedConnection = state2:GetPropertyChangedSignal("AbsoluteSize"):Connect(reportSize)
		return function()
			absoluteSizeChangedConnection:Disconnect()
		end
	end, { state2, props.onAbsoluteSizeChange })

	if props.prefix == "" then
		return nil
	end

	local v5 = not (state3 > 0) and 0 or v.Padding.XSmall
	local v6 = state3 + v5
	local v7 = math.max(0, (math.min(v6, props.maxHeight or v6)))
	local createElement = React.createElement
	local frame = RoactGamepad.Focusable.Frame
	local v8 = {
		LayoutOrder = props.LayoutOrder,
		Size = 0,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		SelectionGroup = true,
		SelectionBehaviorDown = 0,
		defaultChild = 0,
		inputBindings = 0,
		ref = 0
	}
	local size

	if props.Size then
		size = UDim2.new(props.Size.X.Scale, props.Size.X.Offset, 0, v7)
	else
		size = UDim2.new(1, 0, 0, v7)
	end

	v8.Size = size

	v8.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
	v8.defaultChild = ref
	v8.inputBindings = props.onCancel
		and {
			CancelSearch = RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonB, props.onCancel)
		}
		or nil

	v8.ref = setState2
	return createElement(frame, v8, {
		Scroll = React.createElement("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1),
			CanvasSize = UDim2.fromOffset(0, v6),
			ScrollBarThickness = 0,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Selectable = false,
			ClipsDescendants = true
		}, {
			Content = React.createElement(SduiFeatureEntryPoint, {
				appPage = SearchAutocompleteSurface,
				configKey = getSearchAutocompleteConfigKey(current),
				shouldDisplayLoading = false,
				shouldDisplayError = false,
				Position = UDim2.fromOffset(0, v5),
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				additionalAnalyticsData = { prefix = current },
				ref = setState
			})
		})
	})
end

return React.memo(React.forwardRef(SduiSearchAutocomplete))
