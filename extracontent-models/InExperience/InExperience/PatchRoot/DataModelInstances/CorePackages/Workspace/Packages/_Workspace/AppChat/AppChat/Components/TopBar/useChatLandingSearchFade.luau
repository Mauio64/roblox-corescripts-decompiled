local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local UserInputService = game:GetService("UserInputService")

local Foundation = require(parent.Foundation)
local Motion = require(parent.Motion)
local React = require(parent.React)

local FIntAppChatSearchFadeMilliseconds = require(AppChat.Flags.FIntAppChatSearchFadeMilliseconds)

local function useChatLandingSearchFade(flag: boolean)
	local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
	local v, v2 = Motion.useMotion({
		progress = flag and 1 or 0
	})
	local state, setState = React.useState(flag)
	local state2, setState2 = React.useState(not flag)
	local ref = React.useRef(nil)

	React.useEffect(function()
		if flag or not state then
			return
		end

		local function releaseIfInsideSearchLayer(focusedTextBox) -- 1 equivalent call inferred from this helper
			local current = ref.current

			if current ~= nil and focusedTextBox ~= nil and focusedTextBox:IsDescendantOf(current) then
				focusedTextBox:ReleaseFocus()
			end
		end
		releaseIfInsideSearchLayer(UserInputService:GetFocusedTextBox()) -- inferred equivalent call
		local textBoxFocusedConnection = UserInputService.TextBoxFocused:Connect(releaseIfInsideSearchLayer)
		return function()
			textBoxFocusedConnection:Disconnect()
		end
	end, { flag, state })

	React.useEffect(function()
		local v3 = false

		if flag then
			setState(true)
		else
			setState2(true)
		end

		v2(Motion.createState({
			progress = flag and 1 or 0
		}, {
			default = Motion.transition({
				duration = reducedMotion and 0 or FIntAppChatSearchFadeMilliseconds / 1000,
				easingStyle = Enum.EasingStyle.Quad
			})
		}), {
			onAnimationComplete = function(p)
				if v3 or p ~= true then
					return
				end

				if flag then
					setState2(false)
				else
					setState(false)
				end
			end
		})

		return function()
			v3 = true
		end
	end, { v2, flag, reducedMotion })

	return {
		fadeProgress = v.progress,
		isSearchLayerRendered = state,
		isDefaultLayerRendered = state2,
		searchLayerRef = ref
	}
end

return useChatLandingSearchFade
