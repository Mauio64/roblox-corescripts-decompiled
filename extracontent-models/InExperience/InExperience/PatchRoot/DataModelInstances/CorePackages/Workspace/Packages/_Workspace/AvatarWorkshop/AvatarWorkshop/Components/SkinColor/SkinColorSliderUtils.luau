local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

local DefaultBodyColorRanges = require(AvatarWorkshop.Constants.DefaultBodyColorRanges)

local SkinColorSliderUtils = {}

local v = nil

local function getDistanceAndScaleBetweenColors(color: Color3, color2: Color3, color3: Color3)
	local vector3 = Vector3.new(color.R, color.G, color.B)
	local vector3_2 = Vector3.new(color2.R, color2.G, color2.B)
	local vector3_3 = Vector3.new(color3.R, color3.G, color3.B)

	local vector = vector3_2 - vector3
	local vector2 = vector3_3 - vector3

	if vector2:Dot(vector) <= 0 then
		return vector2.Magnitude, 0
	end

	local vector4 = vector3_3 - vector3_2

	if vector4:Dot(vector) >= 0 then
		return vector4.Magnitude, 1
	end

	return vector:Cross(vector2).Magnitude / vector.Magnitude, vector.Unit:Dot(vector2) / vector.Magnitude
end

local function getDistanceAndScaleForRange(range, color: Color3)
	local v2 = 10
	local v3 = 0

	for i = 1, #range - 1 do
		local distanceAndScaleBetweenColors, v4 = getDistanceAndScaleBetweenColors(range[i], range[i + 1], color)

		if not (distanceAndScaleBetweenColors < v2) then
			continue
		end

		v3 = (i - 1 + v4) / (#range - 1)
		v2 = distanceAndScaleBetweenColors
	end

	return v2, v3
end

function SkinColorSliderUtils.colorAt(sequence, value: number)
	local keypoints = sequence.Keypoints
	local v2 = math.clamp(value, 0, 1)

	if v2 <= keypoints[1].Time then
		return keypoints[1].Value
	end

	if keypoints[#keypoints].Time <= v2 then
		return keypoints[#keypoints].Value
	end

	for i = 1, #keypoints - 1 do
		local keypoint = keypoints[i]
		local keypoint2 = keypoints[i + 1]

		if keypoint.Time <= v2 and v2 <= keypoint2.Time then
			local v3 = keypoint2.Time - keypoint.Time
			local v4 = not (v3 > 0) and 0 or (v2 - keypoint.Time) / v3
			return keypoint.Value:Lerp(keypoint2.Value, v4)
		end
	end

	return keypoints[#keypoints].Value
end

function SkinColorSliderUtils.valueFromAbsoluteX(p: number, p2)
	local x = p2.AbsoluteSize.X

	if x <= 0 then
		return 0
	end

	return (math.clamp((p - p2.AbsolutePosition.X) / x, 0, 1))
end

function SkinColorSliderUtils.convertDefaultBodyColorRanges(list)
	local result = table.create(#list)

	for _, item in list do
		table.insert(result, { rangeId = item[1]:ToHex(), range = item })
	end

	return result
end

function SkinColorSliderUtils.getDefaultRangeStructs()
	if v ~= nil then
		return v
	end

	local convertDefaultBodyColorRanges = SkinColorSliderUtils.convertDefaultBodyColorRanges(DefaultBodyColorRanges)
	v = convertDefaultBodyColorRanges
	return convertDefaultBodyColorRanges
end

function SkinColorSliderUtils.getRangeById(p: string, items)
	for _, item in items do
		if item.rangeId == p then
			return item.range
		end
	end

	return nil
end

function SkinColorSliderUtils.rangeToColorSequence(list)
	if #list == 1 then
		return ColorSequence.new(list[1])
	end

	local colorSequenceKeypoints = table.create(#list)

	for k, item in list do
		local v2 = (k - 1) / (#list - 1)
		colorSequenceKeypoints[k] = ColorSequenceKeypoint.new(v2, item)
	end

	return ColorSequence.new(colorSequenceKeypoints)
end

function SkinColorSliderUtils.getColorAtValueInRange(p, p2: number)
	return SkinColorSliderUtils.colorAt(SkinColorSliderUtils.rangeToColorSequence(p), p2)
end

function SkinColorSliderUtils.getSwatchDisplayColorForRangeId(p: string, p2)
	local v2 = p2 or SkinColorSliderUtils.getDefaultRangeStructs()
	local rangeById = SkinColorSliderUtils.getRangeById(p, v2)

	if rangeById == nil then
		return nil
	end

	return SkinColorSliderUtils.getColorAtValueInRange(rangeById, 0.5)
end

function SkinColorSliderUtils.getFallbackSkinColorSelection(p)
	local v2 = (p or SkinColorSliderUtils.getDefaultRangeStructs())[9]

	if v2 == nil then
		return nil, 0.5
	end

	return v2.rangeId, 0.5
end

function SkinColorSliderUtils.findRangeAndSliderValueForColor3(color: Color3, items)
	local v2 = 10
	local rangeId = nil
	local v3 = 0

	for _, item in items do
		local distanceAndScaleForRange, v4 = getDistanceAndScaleForRange(item.range, color)

		if not (distanceAndScaleForRange < v2) then
			continue
		end

		rangeId = item.rangeId
		v3 = v4
		v2 = distanceAndScaleForRange
	end

	return rangeId, v3
end

return SkinColorSliderUtils
