local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local ReactOtter = require(parent.ReactOtter)

local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local CommentLongPressTiming = require(script.Parent.CommentLongPressTiming)

local useTokens = Foundation.Hooks.useTokens

local v = { duration = 0.08, easingStyle = Enum.EasingStyle.Quad }

local v2 = { duration = 0.15, easingStyle = Enum.EasingStyle.Quad }

local function CommentRowHighlight(props)
	local v3 = useTokens()
	local v4, v5 = ReactOtter.useAnimatedBinding(0)
	React.useEffect(function()
		if props.phase == "Charging" then
			local thread = task.delay(CommentLongPressTiming.CHARGE_DELAY_SECONDS, function()
				v5(ReactOtter.ease(1, {
					duration = CommentLongPressTiming.HOLD_SECONDS - CommentLongPressTiming.CHARGE_DELAY_SECONDS,
					easingStyle = Enum.EasingStyle.Sine
				}))
			end)
			return function()
				task.cancel(thread)
			end
		end

		local ease = ReactOtter.ease
		local v6 = props.phase == "Active" and 1 or 0
		local v7 = if props.phase == "Active" then v else v2
		v5(ease(v6, v7))

		return nil
	end, { props.phase })

	local shift_200 = v3.Color.Shift.Shift_200
	local backgroundStyle = v4:map(function(p: number)
		return {
			Color3 = shift_200.Color3,
			Transparency = math.lerp(1, shift_200.Transparency, p)
		}
	end)
	local restStyle

	if FFlagMomentsEngagementToasts then
		restStyle = props.restStyle
	end

	if restStyle ~= nil then
		local color3 = restStyle.Color3 or shift_200.Color3
		local transparency = restStyle.Transparency or 1
		backgroundStyle = v4:map(function(p: number)
			return {
				Color3 = color3:Lerp(shift_200.Color3, p),
				Transparency = math.lerp(transparency, shift_200.Transparency, p)
			}
		end)
	end

	return React.createElement(Foundation.View, {
		tag = {
			["size-full radius-medium"] = true,
			["shadow-raised-100"] = props.phase == "Active"
		},
		backgroundStyle = backgroundStyle,
		ZIndex = 0,
		testId = `moments-comment-highlight-{props.commentId}`
	})
end

return React.memo(CommentRowHighlight)
