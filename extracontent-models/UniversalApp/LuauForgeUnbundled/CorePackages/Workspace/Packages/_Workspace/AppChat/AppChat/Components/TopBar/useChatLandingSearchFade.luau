local UserInputService = game:GetService("UserInputService")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local Motion = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Motion")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")

local FIntAppChatSearchFadeMilliseconds = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FIntAppChatSearchFadeMilliseconds")

local function useChatLandingSearchFade(p2)
	local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
	local v5, v6 = Motion.useMotion({
		progress = p2 and 1 or 0
	})
	local state, setState = React.useState(p2)
	local state2, setState2 = React.useState(not p2)
	local ref = React.useRef(nil)

	React.useEffect(function()
		if p2 or not state then
			return
		end

		local function releaseIfInsideSearchLayer(instance)
			local current = ref.current

			if current ~= nil and instance ~= nil and instance:IsDescendantOf(current) then
				instance:ReleaseFocus()
			end
		end
		local focusedTextBox = UserInputService:GetFocusedTextBox()
		local current = ref.current

		if current ~= nil and focusedTextBox ~= nil and focusedTextBox:IsDescendantOf(current) then
			focusedTextBox:ReleaseFocus()
		end

		local textBoxFocusedConnection = UserInputService.TextBoxFocused:Connect(releaseIfInsideSearchLayer)
		return function()
			textBoxFocusedConnection:Disconnect()
		end
	end, { p2, state })

	React.useEffect(function()
		local v7 = false

		if p2 then
			setState(true)
		else
			setState2(true)
		end

		v6(Motion.createState({
			progress = p2 and 1 or 0
		}, {
			default = Motion.transition({
				duration = reducedMotion and 0 or FIntAppChatSearchFadeMilliseconds / 1000,
				easingStyle = Enum.EasingStyle.Quad
			})
		}), {
			onAnimationComplete = function(p3)
				if v7 or p3 ~= true then
					return
				end

				if p2 then
					setState2(false)
				else
					setState(false)
				end
			end
		})

		return function()
			v7 = true
		end
	end, { v6, p2, reducedMotion })

	return {
		fadeProgress = v5.progress,
		isSearchLayerRendered = state,
		isDefaultLayerRendered = state2,
		searchLayerRef = ref
	}
end

return useChatLandingSearchFade
