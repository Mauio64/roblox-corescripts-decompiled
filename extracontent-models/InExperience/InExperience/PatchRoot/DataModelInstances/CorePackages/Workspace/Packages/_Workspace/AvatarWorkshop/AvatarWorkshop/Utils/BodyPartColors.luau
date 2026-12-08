local frozen = table.freeze({
	Enum.BodyPart.Head,
	Enum.BodyPart.Torso,
	Enum.BodyPart.LeftArm,
	Enum.BodyPart.RightArm,
	Enum.BodyPart.LeftLeg,
	Enum.BodyPart.RightLeg
})

local function getColor(data, p)
	if p == Enum.BodyPart.Head then
		return data.HeadColor
	end

	if p == Enum.BodyPart.Torso then
		return data.TorsoColor
	end

	if p == Enum.BodyPart.LeftArm then
		return data.LeftArmColor
	end

	if p == Enum.BodyPart.RightArm then
		return data.RightArmColor
	end

	if p == Enum.BodyPart.LeftLeg then
		return data.LeftLegColor
	end

	return data.RightLegColor
end

local BodyPartColors = {}
BodyPartColors.BODY_PARTS = frozen
BodyPartColors.getColor = getColor

function BodyPartColors.getColors(p)
	local colors = table.create(#frozen)

	for _, v in frozen do
		table.insert(colors, getColor(p, v))
	end

	return colors
end

function BodyPartColors.setColor(p, p2, color: Color3): boolean
	if getColor(p, p2) == color then
		return false
	end

	if p2 == Enum.BodyPart.Head then
		p.HeadColor = color
	elseif p2 == Enum.BodyPart.Torso then
		p.TorsoColor = color
	elseif p2 == Enum.BodyPart.LeftArm then
		p.LeftArmColor = color
	elseif p2 == Enum.BodyPart.RightArm then
		p.RightArmColor = color
	elseif p2 == Enum.BodyPart.LeftLeg then
		p.LeftLegColor = color
	else
		p.RightLegColor = color
	end

	return true
end

return BodyPartColors
