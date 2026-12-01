local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local parent = ChatUIPrimitives.Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)

local FFlagExpChatIdentityDisplayColor = require(ChatUIPrimitives.Flags.FFlagExpChatIdentityDisplayColor)
require(script.Parent.Parent.Types)

local function useIdentityNameStyle(object)
	local default = Foundation.Hooks.useTokens().Color.Content.Default
	local v = React.useMemo(function()
		return object:map(function(p)
			if p and p.displayColor then
				return { Color3 = p.displayColor, Transparency = default.Transparency }
			end

			return default
		end)
	end, { object, default })
	return if FFlagExpChatIdentityDisplayColor then v else nil
end

return useIdentityNameStyle
