local parent = script.Parent.Parent

local v = require(parent.SharedFlags.FFlagCapturesGalleryAboveSideSheet)
local Constants = require(parent.InExperienceSideSheetStore.Constants)

if v then
	local SharedFlags = require(parent.SharedFlags)
	v = SharedFlags.FFlagKeepSideSheetOpenBesideMenu and require(parent.InExperienceSideSheetUtils.isSideSheetEnabled)
end

return {
	AnalyticsSource = "Captures",
	CapturesContext = "Captures",
	CarouselDirection = { Left = "Left", Right = "Right" },
	CapturesActiveLocalStorageKey = "ScreenshotsFeatureActiveUserIds",
	DeleteWarningModalOptOutStorageKey = "CapturesDeleteModalOptOutUserIds",
	LastFlashOccurrenceTsLocalStorageKey = "LastFlashOccurrenceTimestampMs",
	CaptureControlsPositionStorageKey = "CaptureControlsPosition",
	CarouselDisplayOrder = not v and 7 or Constants.GalleryCarouselDisplayOrder,
	CreationFlowDisplayOrder = not v and 8 or Constants.GalleryCreationFlowDisplayOrder,
	HotkeyTooltipDisplayOrder = 6,
	LoggerKey = "Captures",
	OverlayName = "CaptureOverlay",
	OverlayDisplayOrder = 5,
	ReactName = "CapturesApp",
	RoduxKey = "CapturesInExperience",
	StatusCodes = { OK = 200, FORBIDDEN = 403 },
	FlashTimeout = 1,
	MomentsEligibilityTimeout = 2,
	CaptureSaveTimeout = 60,
	ToastDuration = 2,
	ZIndex = { Entrypoint = 1, Toasts = 5 },
	AssetTypeIdToAccessoryTypeEnum = {
		[tostring(Enum.AssetType.Hat.Value)] = Enum.AccessoryType.Hat,
		[tostring(Enum.AssetType.HairAccessory.Value)] = Enum.AccessoryType.Hair,
		[tostring(Enum.AssetType.FaceAccessory.Value)] = Enum.AccessoryType.Face,
		[tostring(Enum.AssetType.NeckAccessory.Value)] = Enum.AccessoryType.Neck,
		[tostring(Enum.AssetType.ShoulderAccessory.Value)] = Enum.AccessoryType.Shoulder,
		[tostring(Enum.AssetType.FrontAccessory.Value)] = Enum.AccessoryType.Front,
		[tostring(Enum.AssetType.BackAccessory.Value)] = Enum.AccessoryType.Back,
		[tostring(Enum.AssetType.WaistAccessory.Value)] = Enum.AccessoryType.Waist,
		[tostring(Enum.AssetType.TShirtAccessory.Value)] = Enum.AccessoryType.TShirt,
		[tostring(Enum.AssetType.ShirtAccessory.Value)] = Enum.AccessoryType.Shirt,
		[tostring(Enum.AssetType.PantsAccessory.Value)] = Enum.AccessoryType.Pants,
		[tostring(Enum.AssetType.JacketAccessory.Value)] = Enum.AccessoryType.Jacket,
		[tostring(Enum.AssetType.SweaterAccessory.Value)] = Enum.AccessoryType.Sweater,
		[tostring(Enum.AssetType.ShortsAccessory.Value)] = Enum.AccessoryType.Shorts,
		[tostring(Enum.AssetType.LeftShoeAccessory.Value)] = Enum.AccessoryType.LeftShoe,
		[tostring(Enum.AssetType.RightShoeAccessory.Value)] = Enum.AccessoryType.RightShoe,
		[tostring(Enum.AssetType.DressSkirtAccessory.Value)] = Enum.AccessoryType.DressSkirt,
		[tostring(Enum.AssetType.EyebrowAccessory.Value)] = Enum.AccessoryType.Eyebrow,
		[tostring(Enum.AssetType.EyelashAccessory.Value)] = Enum.AccessoryType.Eyelash
	},
	AssetTypeIdStringToHumanoidDescriptionProp = {
		[tostring(Enum.AssetType.TShirt.Value)] = "GraphicTShirt",
		[tostring(Enum.AssetType.Hat.Value)] = "HatAccessory",
		[tostring(Enum.AssetType.Shirt.Value)] = "Shirt",
		[tostring(Enum.AssetType.Pants.Value)] = "Pants",
		[tostring(Enum.AssetType.Head.Value)] = "Head",
		[tostring(Enum.AssetType.Face.Value)] = "Face",
		[tostring(Enum.AssetType.Torso.Value)] = "Torso",
		[tostring(Enum.AssetType.RightArm.Value)] = "RightArm",
		[tostring(Enum.AssetType.LeftArm.Value)] = "LeftArm",
		[tostring(Enum.AssetType.LeftLeg.Value)] = "LeftLeg",
		[tostring(Enum.AssetType.RightLeg.Value)] = "RightLeg",
		[tostring(Enum.AssetType.HairAccessory.Value)] = "HairAccessory",
		[tostring(Enum.AssetType.FaceAccessory.Value)] = "FaceAccessory",
		[tostring(Enum.AssetType.NeckAccessory.Value)] = "NeckAccessory",
		[tostring(Enum.AssetType.ShoulderAccessory.Value)] = "ShouldersAccessory",
		[tostring(Enum.AssetType.FrontAccessory.Value)] = "FrontAccessory",
		[tostring(Enum.AssetType.BackAccessory.Value)] = "BackAccessory",
		[tostring(Enum.AssetType.WaistAccessory.Value)] = "WaistAccessory",
		[tostring(Enum.AssetType.DynamicHead.Value)] = "Head"
	}
}
