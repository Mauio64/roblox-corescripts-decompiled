local module = require("@luauforge/deferred/hct")
local module2 = require("@luauforge/deferred/hcv")
local useNavigation = require("@luauforge/deferred/hcz").useNavigation
local avatarScreen = require("@luauforge/deferred/hcA").Enums.AvatarScreen
local module3 = require("@luauforge/deferred/hcx")
local fFlagAXPhotoboothMomentsPage = module3.FFlagAXPhotoboothMomentsPage

local fFlagAXShowPhotoboothMomentsButtonFtuxTooltip = module3.FFlagAXShowPhotoboothMomentsButtonFtuxTooltip
local fFlagAXPhotoboothMomentsLogging = module3.FFlagAXPhotoboothMomentsLogging

local fFlagAXRobuxBalanceAndPhotoboothButtonOverMedia = module3.FFlagAXRobuxBalanceAndPhotoboothButtonOverMedia
local module4 = require("@luauforge/deferred/hcB")

local useUnifiedEventTagging = module4.useUnifiedEventTagging
local unifiedEventLogEnums = module4.UnifiedEventLogEnums
local unifiedLoggingElementNameEnums = module4.Enums.UnifiedLoggingElementNameEnums

local iconName = module2.Enums.IconName
local iconSize = module2.Enums.IconSize

require("@luauforge/deferred/hcu")

local defineFastString = game:DefineFastString(
	"AXPhotoboothMomentsButtonFtuxTooltip",
	"AXPhotoboothMomentsButtonFtuxTooltip"
)
local frozen

if fFlagAXPhotoboothMomentsLogging then
	frozen = table.freeze({
		action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
		elementName = unifiedLoggingElementNameEnums.PHOTOBOOTH_MOMENTS.AVATAR_PREVIEW_BUTTON
	})
else
	frozen = nil
end

local v5 = fFlagAXPhotoboothMomentsLogging
	and {
		hasDeferredActions = false,
		sessionTagName = module4.UnifiedEventLogConstants.L2_SESSION_TAG_NAME
	}
	or nil

local function usePhotoboothMomentsButtonViewModel(p2)
	local v6 = module2.Hooks.useTokens()
	local v7 = if fFlagAXPhotoboothMomentsPage then useNavigation() else nil

	local ref = if fFlagAXShowPhotoboothMomentsButtonFtuxTooltip then module.useRef(nil) else nil

	local ref2 = if fFlagAXPhotoboothMomentsLogging then module.useRef(nil) else nil

	if fFlagAXPhotoboothMomentsLogging then
		useUnifiedEventTagging({ ref = ref2, payload = frozen, options = v5 })
	end

	local function fn()
		if fFlagAXShowPhotoboothMomentsButtonFtuxTooltip and ref and ref.current then
			ref.current()
		end

		if fFlagAXPhotoboothMomentsPage then
			v7.navigate(avatarScreen.PhotoboothMomentsPage)
		end
	end

	local v10 = module.useCallback(fn, { if fFlagAXPhotoboothMomentsPage then v7 else nil })

	local v11 = {
		size = UDim2.fromOffset(v6.Size.Size_1100, v6.Size.Size_1100),
		backgroundStyle = 0,
		iconName = 0,
		iconSize = 0,
		iconStyle = 0,
		onActivated = 0,
		tooltipProps = 0,
		buttonRef = 0,
		LayoutOrder = 0
	}

	local v12 = if fFlagAXRobuxBalanceAndPhotoboothButtonOverMedia then v6.Color.OverMedia.OverMedia_0 else v6.Color.Surface.Surface_100
	v11.backgroundStyle = v12

	v11.iconName = iconName.FrameVideoCamera
	v11.iconSize = iconSize.Medium
	v11.iconStyle = v6.Color.Content.Emphasis
	v11.onActivated = v10

	v11.tooltipProps = fFlagAXShowPhotoboothMomentsButtonFtuxTooltip and {
		popoverSide = "Left",
		tooltipStorageKey = defineFastString,
		tooltipLocalizationKey = "Feature.Avatar.Label.ShareAvatarToMoments",
		showTooltip = true,
		dismissTooltipRef = ref
	} or nil

	if not fFlagAXPhotoboothMomentsLogging then
		ref2 = nil
	end

	v11.buttonRef = ref2
	v11.LayoutOrder = p2.LayoutOrder
	return v11
end

return usePhotoboothMomentsButtonViewModel
