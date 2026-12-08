local v = {
	"ChinRaiser",
	"ChinRaiserUpperLip",
	"Corrugator",
	"EyesLookDown",
	"EyesLookLeft",
	"EyesLookRight",
	"EyesLookUp",
	"FlatPucker",
	"Funneler",
	"JawDrop",
	"JawLeft",
	"JawRight",
	"LeftBrowLowerer",
	"LeftCheekPuff",
	"LeftCheekRaiser",
	"LeftDimpler",
	"LeftEyeClosed",
	"LeftEyeUpperLidRaiser",
	"LeftInnerBrowRaiser",
	"LeftLipCornerDown",
	"LeftLipCornerPuller",
	"LeftLipStretcher",
	"LeftLowerLipDepressor",
	"LeftNoseWrinkler",
	"LeftOuterBrowRaiser",
	"LeftUpperLipRaiser",
	"LipPresser",
	"LipsTogether",
	"LowerLipSuck",
	"MouthLeft",
	"MouthRight",
	"Pucker",
	"RightBrowLowerer",
	"RightCheekPuff",
	"RightCheekRaiser",
	"RightDimpler",
	"RightEyeClosed",
	"RightEyeUpperLidRaiser",
	"RightInnerBrowRaiser",
	"RightLipCornerDown",
	"RightLipCornerPuller",
	"RightLipStretcher",
	"RightLowerLipDepressor",
	"RightNoseWrinkler",
	"RightOuterBrowRaiser",
	"RightUpperLipRaiser",
	"TongueDown",
	"TongueOut",
	"TongueUp",
	"UpperLipSuck"
}

local function storeFaceControls(faceControls)
	for _, v2 in v do
		local v3 = faceControls[v2]

		if type(v3) ~= "number" or v3 == 0 then
			v3 = nil
		end

		faceControls:SetAttribute("Scene3DFace_" .. v2, v3)
	end
end

return {
	storeFaceExpressions = function(faceControls)
		if faceControls:IsA("FaceControls") then
			storeFaceControls(faceControls)
		end

		for _, faceControls2 in faceControls:GetDescendants() do
			if faceControls2:IsA("FaceControls") then
				storeFaceControls(faceControls2)
			end
		end
	end,
	FACS_ATTRIBUTE_PREFIX = "Scene3DFace_",
	FACS_PROPERTIES = v
}
