local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local ReactOtter = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ReactOtter")

local FFlagMomentsEngagementToasts = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsEngagementToasts")
local CommentLongPressTiming = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments/List/Rows/CommentRow/CommentLongPressTiming")

local useTokens = Foundation.Hooks.useTokens

local v5 = { duration = 0.08, easingStyle = Enum.EasingStyle.Quad }

local v6 = { duration = 0.15, easingStyle = Enum.EasingStyle.Quad }

local function CommentRowHighlight(props)
	local v7 = useTokens()
	local v8, v9 = ReactOtter.useAnimatedBinding(0)
	React.useEffect(function()
		if props.phase == "Charging" then
			local thread = task.delay(CommentLongPressTiming.CHARGE_DELAY_SECONDS, function()
				v9(ReactOtter.ease(1, {
					duration = CommentLongPressTiming.HOLD_SECONDS - CommentLongPressTiming.CHARGE_DELAY_SECONDS,
					easingStyle = Enum.EasingStyle.Sine
				}))
			end)
			return function()
				task.cancel(thread)
			end
		end

		local ease = ReactOtter.ease
		local v11 = props.phase == "Active" and 1 or 0
		local v12 = if props.phase == "Active" then v5 else v6
		v9(ease(v11, v12))

		return nil
	end, { props.phase })

	local shift_200 = v7.Color.Shift.Shift_200
	local v10 = v8:map(function(p2)
		return {
			Color3 = shift_200.Color3,
			Transparency = math.lerp(1, shift_200.Transparency, p2)
		}
	end)

	local restStyle = if FFlagMomentsEngagementToasts then props.restStyle else nil

	if restStyle ~= nil then
		local color3 = restStyle.Color3 or shift_200.Color3
		local transparency = restStyle.Transparency or 1
		v10 = v8:map(function(p2)
			return {
				Color3 = color3:Lerp(shift_200.Color3, p2),
				Transparency = math.lerp(transparency, shift_200.Transparency, p2)
			}
		end)
	end

	return React.createElement(Foundation.View, {
		tag = {
			["size-full radius-medium"] = true,
			["shadow-raised-100"] = props.phase == "Active"
		},
		backgroundStyle = v10,
		ZIndex = 0,
		testId = `moments-comment-highlight-{props.commentId}`
	})
end

return React.memo(CommentRowHighlight)
