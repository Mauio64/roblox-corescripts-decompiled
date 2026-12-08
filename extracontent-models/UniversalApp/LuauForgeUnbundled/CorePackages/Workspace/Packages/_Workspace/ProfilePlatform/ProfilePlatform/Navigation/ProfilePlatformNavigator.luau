local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")
local SetAlias = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SetAlias")
local ProfileContextualMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/ProfileContextualMenu")
local EditProfileLanding = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/EditProfile/EditProfileLanding")
local EditDisplayNameErrorModal = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/EditProfile/EditDisplayNameErrorModal")
local UsernameInsufficientFundsModal = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/EditProfile/UsernameInsufficientFundsModal")
local module7 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/EditProfile/Enums")
local ProfilePlatformViewAdaptor = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/ProfilePlatformViewAdaptor")
local setAliasModal = SetAlias.SetAliasModal
local EditProfileScreenViewAdapter = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/EditProfile/EditProfileScreenViewAdapter")
local EditProfileToastScreen = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/EditProfile/EditProfileToastScreen")
local EditProfileBackgroundContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/EditProfileBackgroundContainer")
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/CommunityVerificationModal")
local fFlagEnableGroupHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnableGroupHeader

local v6 = if fFlagEnableGroupHeader then require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/CommunityVerificationModal/CommunityVerificationModalRoute") else nil

local InspectAvatarSheetContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/InspectAvatar/InspectAvatarSheetContainer")
local PurchaseConfirmationModal = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/InspectAvatar/PurchaseConfirmationModal")
local InsufficientRobuxDialog = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/InspectAvatar/InsufficientRobuxDialog")
local MomentsGridPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/Moments/MomentsGridPage")
local MomentsFeedPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/Moments/MomentsFeedPage")
local fFlagSocialEnableProfileInspectAndBuy = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagSocialEnableProfileInspectAndBuy
local FFlagProfilePlatformEnableMoments = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagProfilePlatformEnableMoments")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local RoactNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactNavigation")

local fFlagEditProfileBackgroundEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEditProfileBackgroundEnabled
local FFlagEnableCommunityVerificationModal = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Flags/FFlagEnableCommunityVerificationModal")
local fFlagEditProfileImageV2Enabled = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEditProfileImageV2Enabled
local fFlagAXEnableProfileTab = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagAXEnableProfileTab
local fFlagAXHideBottomNavForEditProfileImage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagAXHideBottomNavForEditProfileImage
local fFlagEnableBottomNavOnMarketplace = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnableBottomNavOnMarketplace
local fFlagAXSaveManagerOutsideAX = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagAXSaveManagerOutsideAX

local v7 = { overlayEnabled = true, overlayTransparency = 0.5, absorbInput = true }

local v8 = { overlayEnabled = false, absorbInput = true, renderUnderlyingPage = true }

local function makeFullBleedNavigationOptions(p2, p3)
	local v9 = p3 or v8
	return function(p4)
		if p4.navigation.getParam("fullBleed") then
			return v9
		end

		return p2
	end
end

local function LazyEditProfileImageContainer(p2)
	local EditProfileImageContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/EditProfileImage/EditProfileImageContainer")
	return React.createElement(EditProfileImageContainer, p2)
end

local v14 = {
	{ [Enums.Screens.ProfileMain] = ProfilePlatformViewAdaptor },
	{
		[Enums.Screens.EditProfilePage] = {
			screen = EditProfileLanding,
			navigationOptions = fFlagAXEnableProfileTab and function(p2)
				if p2.navigation.getParam("fullBleed") then
					return v8
				end

				return v7
			end or v7
		}
	},
	{
		[Enums.Screens.EditDisplayNameErrorModal] = {
			screen = EditDisplayNameErrorModal,
			navigationOptions = v7
		}
	},
	{
		[Enums.Screens.UsernameInsufficientFundsModal] = {
			screen = UsernameInsufficientFundsModal,
			navigationOptions = v7
		}
	},
	{
		[Enums.Screens.SetAliasModal] = {
			screen = setAliasModal,
			navigationOptions = v7
		}
	},
	{
		[Enums.Screens.ContextualMenu] = {
			screen = ProfileContextualMenu,
			navigationOptions = {
				overlayEnabled = true,
				overlayTransparency = 1,
				absorbInput = false
			}
		}
	}
}

if FFlagEnableCommunityVerificationModal then
	local communityVerificationModal = Enums.Screens.CommunityVerificationModal

	if fFlagEnableGroupHeader then
		v5 = v6
	end

	local v15 = {
		[communityVerificationModal] = { screen = v5, navigationOptions = v7 }
	}
	table.insert(v14, v15)
end

if fFlagEditProfileBackgroundEnabled then
	local v15 = {
		[Enums.Screens.EditProfileBackground] = {
			screen = EditProfileBackgroundContainer,
			navigationOptions = {
				overlayEnabled = false,
				absorbInput = true,
				renderUnderlyingPage = true
			}
		}
	}
	table.insert(v14, v15)
end

local editProfileSubScreen = module7.Screens.EditProfileSubScreen
local v17

if fFlagAXEnableProfileTab then
	local v18 = {
		overlayEnabled = true,
		overlayTransparency = 0.5,
		absorbInput = false
	}

	v17 = function(p2)
		if p2.navigation.getParam("fullBleed") then
			return v8
		end

		return v18
	end
else
	v17 = { overlayEnabled = true, overlayTransparency = 0.5, absorbInput = false }
end

local v15 = {
	[editProfileSubScreen] = { screen = EditProfileScreenViewAdapter, navigationOptions = v17 }
}
table.insert(v14, v15)

local v18 = {
	[module7.Screens.EditProfileToast] = {
		screen = EditProfileToastScreen,
		navigationOptions = {
			overlayEnabled = true,
			overlayTransparency = 1,
			absorbInput = false
		}
	}
}
table.insert(v14, v18)

if fFlagEditProfileImageV2Enabled then
	local v19

	if fFlagAXHideBottomNavForEditProfileImage and fFlagEnableBottomNavOnMarketplace then
		v19 = false
	end

	local v20 = {
		overlayEnabled = true,
		overlayTransparency = 1,
		absorbInput = true,
		tabBarVisible = v19
	}

	local v21 = {
		overlayEnabled = false,
		absorbInput = true,
		renderUnderlyingPage = true,
		tabBarVisible = v19
	}

	local editProfileImageProfilePlatform = module7.Screens.EditProfileImageProfilePlatform
	local v23 = {
		screen = LazyEditProfileImageContainer,
		params = fFlagAXSaveManagerOutsideAX and { runAvatarSaveManager = true } or nil,
		navigationOptions = 0
	}
	local v24

	if fFlagAXEnableProfileTab then
		local v25 = v21 or v8
		v24 = function(p2)
			if p2.navigation.getParam("fullBleed") then
				return v25
			end

			return v20
		end
	else
		v24 = v20
	end

	v23.navigationOptions = v24
	local v22 = { [editProfileImageProfilePlatform] = v23 }
	table.insert(v14, v22)
end

if fFlagSocialEnableProfileInspectAndBuy then
	local v19 = {
		[Enums.Screens.InspectAvatarSheet] = {
			screen = InspectAvatarSheetContainer,
			navigationOptions = {
				overlayEnabled = true,
				overlayTransparency = 1,
				absorbInput = true
			}
		}
	}
	table.insert(v14, v19)

	local v20 = {
		[Enums.Screens.PurchaseConfirmationModal] = {
			screen = PurchaseConfirmationModal,
			navigationOptions = v7
		}
	}
	table.insert(v14, v20)

	local v21 = {
		[Enums.Screens.InsufficientRobuxDialog] = {
			screen = InsufficientRobuxDialog,
			navigationOptions = v7
		}
	}
	table.insert(v14, v21)
end

if FFlagProfilePlatformEnableMoments then
	local v19 = {
		[Enums.Screens.MomentsAll] = {
			screen = MomentsGridPage,
			navigationOptions = {
				overlayEnabled = false,
				absorbInput = true,
				renderUnderlyingPage = true
			}
		}
	}
	table.insert(v14, v19)

	local v20 = {
		[Enums.Screens.MomentsFeed] = {
			screen = MomentsFeedPage,
			navigationOptions = { overlayEnabled = false, absorbInput = true }
		}
	}
	table.insert(v14, v20)
end

return (RoactNavigation.createRobloxStackNavigator(v14, {
	defaultNavigationOptions = {
		overlayEnabled = true,
		absorbInput = true,
		overlayTransparency = 1,
		disableBackButton = true
	},
	mode = RoactNavigation.StackPresentationStyle.Overlay
}))
