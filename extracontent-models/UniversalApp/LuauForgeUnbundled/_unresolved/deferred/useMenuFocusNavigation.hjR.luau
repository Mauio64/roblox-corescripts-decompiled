local GuiService = game:GetService("GuiService")

local module = require("@luauforge/deferred/hju")
local module2 = require("@luauforge/deferred/hjS")
local module3 = require("@luauforge/deferred/hjT")
local module4 = require("@luauforge/deferred/hjU")
local module5 = require("@luauforge/deferred/hjV")

local navigateBack = module2.FocusNavigationEventNameEnum.NavigateBack
local navigateBacks = {
	[Enum.KeyCode.ButtonB] = navigateBack,
	[Enum.KeyCode.Escape] = navigateBack
}

local function isDirectionalInput(): boolean
	return module5.GetInputModeStore().getLastInputType() == module5.Input.Directional
end

local function useMenuFocusNavigation(callback)
	local state, setState = module.useState(nil)
	local ref = module.useRef(nil)

	local v5 = module4.useEventMap(navigateBacks)
	local v6 = module.useMemo(function()
		return {
			[navigateBack] = {
				handler = module3.onRelease(function(object)
					object:cancel()
					callback()
				end)
			}
		}
	end, { callback })
	local v7 = module4.useEventHandlerMap(v6, v5)

	module.useEffect(function()
		if state and module5.GetInputModeStore().getLastInputType() == module5.Input.Directional then
			GuiService:Select(state)
		end
	end, { state })

	module.useEffect(function()
		if not state then
			return nil
		end

		local flag = false
		local function onSelectionChanged()
			local selectedCoreObject = GuiService.SelectedCoreObject

			if selectedCoreObject and selectedCoreObject:IsDescendantOf(state) then
				flag = true
			elseif flag then
				callback()
			end
		end

		local selectedCoreObject = GuiService.SelectedCoreObject

		if selectedCoreObject and selectedCoreObject:IsDescendantOf(state) then
			flag = true
		elseif flag then
			callback()
		end

		local selectedCoreObjectChangedConnection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(onSelectionChanged)
		return function()
			selectedCoreObjectChangedConnection:Disconnect()
		end
	end, { state, callback })

	module.useEffect(function()
		if state then
			return function()
				local selectedCoreObject = GuiService.SelectedCoreObject
				local v8 = selectedCoreObject == nil or not selectedCoreObject:IsDescendantOf(game)
				local current = ref.current

				if
					current
					and v8
					and module5.GetInputModeStore().getLastInputType() == module5.Input.Directional
				then
					GuiService:Select(current)
				end
			end
		end

		return nil
	end, { state })

	return {
		setMenuRoot = module.useCallback(function(p2)
			if type(v7) == "function" then
				v7(p2)
			end

			setState(p2)
		end, { v7 }),
		anchorRef = ref
	}
end

return useMenuFocusNavigation
