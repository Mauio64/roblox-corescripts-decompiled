local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)

local ItemSlotCardBase = require(script.Parent.ItemSlotCardBase)
local AssetSlot = require(script.Parent.AssetSlot)
local BodySlot = require(script.Parent.BodySlot)
local SkinColorSlot = require(script.Parent.SkinColorSlot)

local function ItemSlotCard(props)
	local slotContent2 = nil
	local transparent = false

	if props.slotType == "Asset" then
		local slotContent = props.slotContent
		slotContent2 = React.createElement(AssetSlot, {
			assetId = slotContent.assetId,
			placeholderIcon = slotContent.placeholderIcon
		})

		transparent = slotContent.assetId == nil
	elseif props.slotType == "Body" then
		local slotContent = props.slotContent
		slotContent2 = React.createElement(BodySlot, {
			head = slotContent.head,
			torso = slotContent.torso,
			rightArm = slotContent.rightArm,
			leftArm = slotContent.leftArm,
			rightLeg = slotContent.rightLeg,
			leftLeg = slotContent.leftLeg
		})
	elseif props.slotType == "SkinColor" then
		local slotContent = props.slotContent
		slotContent2 = React.createElement(SkinColorSlot, { skinColors = slotContent.skinColors })
	end

	return React.createElement(ItemSlotCardBase, {
		title = props.text,
		selected = props.selected,
		transparent = transparent,
		onActivated = function()
			props.onActivated(props.id)
		end,
		LayoutOrder = props.LayoutOrder
	}, { SlotContent = slotContent2 })
end

return ItemSlotCard
