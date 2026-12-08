local GuiService = game:GetService("GuiService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local parent = ExpChat.Parent
local Rodux = require(parent.Rodux)
local llama = require(parent.llama)
local dictionary = llama.Dictionary

local Actions = ExpChat.Actions
local ChatLayoutHorizontalAlignmentChanged = require(Actions.ChatLayoutHorizontalAlignmentChanged)
local ChatLayoutVerticalAlignmentChanged = require(Actions.ChatLayoutVerticalAlignmentChanged)
local ChatLayoutOffsetsChanged = require(Actions.ChatLayoutOffsetsChanged)
local ChatLayoutOffsetsReset = require(Actions.ChatLayoutOffsetsReset)
local FFlagExpChatWindowLayoutRules = require(ExpChat.Flags.FFlagExpChatWindowLayoutRules)

local y = GuiService:GetGuiInset().Y

local v = {
	Position = UDim2.new(0, 8, 0, 4),
	AnchorPoint = Vector2.new(0, 0),
	UIListLayoutVerticalAlignment = Enum.VerticalAlignment.Top
}

if FFlagExpChatWindowLayoutRules then
	v.HorizontalAlignment = Enum.HorizontalAlignment.Left
	v.VerticalAlignment = Enum.VerticalAlignment.Top
	v.HorizontalOffset = 8
	v.VerticalOffset = 4
end

local v2 = nil
v2 = Rodux.createReducer(v, {
	[ChatLayoutHorizontalAlignmentChanged.name] = function(data, p)
		local position = data.Position
		local anchorPoint = data.AnchorPoint

		local v3 = not FFlagExpChatWindowLayoutRules and 8 or data.HorizontalOffset

		if p.value == Enum.HorizontalAlignment.Left then
			position = UDim2.new(0, v3, position.Y.Scale, position.Y.Offset)
			anchorPoint = Vector2.new(0, anchorPoint.Y)
		elseif p.value == Enum.HorizontalAlignment.Center then
			position = UDim2.new(0.5, 0, position.Y.Scale, position.Y.Offset)
			anchorPoint = Vector2.new(0.5, anchorPoint.Y)
		elseif p.value == Enum.HorizontalAlignment.Right then
			position = UDim2.new(1, -v3, position.Y.Scale, position.Y.Offset)
			anchorPoint = Vector2.new(1, anchorPoint.Y)
		end

		local join = dictionary.join
		local horizontalAlignment

		if FFlagExpChatWindowLayoutRules then
			horizontalAlignment = p.value
		end

		return join(data, {
			Position = position,
			AnchorPoint = anchorPoint,
			HorizontalAlignment = horizontalAlignment
		})
	end,
	[ChatLayoutVerticalAlignmentChanged.name] = function(data, p)
		local position = data.Position
		local anchorPoint = data.AnchorPoint

		local v3 = not FFlagExpChatWindowLayoutRules and 4 or data.VerticalOffset

		if p.value == Enum.VerticalAlignment.Top then
			position = UDim2.new(position.X.Scale, position.X.Offset, 0, v3)
			anchorPoint = Vector2.new(anchorPoint.X, 0)
		elseif p.value == Enum.VerticalAlignment.Center then
			position = UDim2.new(position.X.Scale, position.X.Offset, 0.5, -y)
			anchorPoint = Vector2.new(anchorPoint.X, 0.5)
		elseif p.value == Enum.VerticalAlignment.Bottom then
			position = UDim2.new(position.X.Scale, position.X.Offset, 1, -v3)
			anchorPoint = Vector2.new(anchorPoint.X, 1)
		end

		local join = dictionary.join
		local v4 = {
			Position = position,
			AnchorPoint = anchorPoint,
			UIListLayoutVerticalAlignment = p.value,
			VerticalAlignment = 0
		}
		local verticalAlignment

		if FFlagExpChatWindowLayoutRules then
			verticalAlignment = p.value
		end

		v4.VerticalAlignment = verticalAlignment
		return join(data, v4)
	end,
	[ChatLayoutOffsetsChanged.name] = function(p, p2)
		local joined = dictionary.join(p, p2.offsets)

		local v3 = v2(joined, ChatLayoutHorizontalAlignmentChanged(joined.HorizontalAlignment))
		return v2(v3, ChatLayoutVerticalAlignmentChanged(joined.VerticalAlignment))
	end,
	[ChatLayoutOffsetsReset.name] = function(p)
		return v2(p, ChatLayoutOffsetsChanged({ HorizontalOffset = 8, VerticalOffset = 4 }))
	end
})

return v2
