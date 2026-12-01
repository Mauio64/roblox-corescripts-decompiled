local Roact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Roact")
local withLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Localization").withLocalization
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UIBlox")
local withStyle = UIBlox.Style.withStyle
local AppNavBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppNavBar")
local visibilityControl = AppNavBar.VisibilityControl
local HeaderBarTitleLeftAligned = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/HeaderBarTitleLeftAligned")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags")
local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagAlignSideSheetWindowCloseRight = SharedFlags.FFlagAlignSideSheetWindowCloseRight
local fFlagEnableHomeRobloxLogo = SharedFlags.FFlagEnableHomeRobloxLogo

local headerBar = UIBlox.App.Bar.HeaderBar
local AppHeaderBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppHeaderBar")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local FFlagAppChatDomLocatorFoundationMigration = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatDomLocatorFoundationMigration")
local createBackFunc = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/TopBar/createBackFunc")
local makeRightAlignedClose = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/TopBar/makeRightAlignedClose")
local ThemeBackground = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ThemeBackground")
local FFlagAppThemeHalloween2026ChatBackground = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppThemeHalloween2026ChatBackground")
local flyoutSidePanelIXP = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedExperimentDefinition").FlyoutSidePanelIXP
local flyoutLeftHeader

if flyoutSidePanelIXP.isFlyoutSidePanelEnabled() then
	flyoutLeftHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FlyoutSidePanel").Components.FlyoutLeftHeader
else
	flyoutLeftHeader = nil
end

local function noOpt(): nil
	return nil
end

return function(data)
	local v5 = if FFlagAppThemeHalloween2026ChatBackground then ThemeBackground.useThemeBackground() else nil
	local v6

	if fFlagAppIaScrollAway or flyoutSidePanelIXP.isFlyoutSidePanelEnabled() then
		v6 = data.navigation.getScreenProps("isInExperience", false)
	else
		v6 = nil
	end

	local screenProps = data.navigation.getScreenProps("topBarHeight", 0)

	local screenProps2 = data.navigation.getScreenProps("navigateToRootStack", nil)
	local v7

	if fFlagAlignSideSheetWindowCloseRight then
		v7 = data.navigation.getScreenProps("wideMode", false)
	else
		v7 = nil
	end

	local v8 = data.shouldRenderCenter and data.renderCenter ~= nil
	local headerText = data.headerText or {}
	local makeBackButton = AppHeaderBar.makeBackButton

	local makeCloseButton = AppHeaderBar.makeCloseButton

	local v11 = if headerText.shouldLocalize then headerText.raw or nil else nil
	return withLocalization({ headerText = v11 })(function(p2)
		local v12 = headerText.shouldLocalize and p2.headerText or headerText.raw
		local renderCenter, v13, fn

		if v8 then
			renderCenter = data.renderCenter
			fn = nil
			v12 = ""
		else
			fn = function()
				return if data.renderRight then not data.rightHidden and data.renderRight() or nil else nil
			end

			renderCenter = nil

			local v14 = createBackFunc({
				navigation = data.navigation,
				navigateToRootStack = screenProps2,
				isRoot = data.isRoot,
				closeInputBar = data.closeInputBar
			})

			local function fn2()
				v14()
			end

			if data.backButtonEnabled then
				v13 = makeBackButton(fn2)

				if FFlagAppChatDomLocatorFoundationMigration and data.backButtonTestId then
					local v15 = v13
					v13 = function()
						return React.createElement(
							Foundation.View,
							{ tag = "auto-xy", testId = data.backButtonTestId },
							{ backButton = v15() }
						)
					end
				end
			elseif data.closeButtonEnabled and fFlagAlignSideSheetWindowCloseRight and not v7 then
				fn = makeRightAlignedClose(fn, makeCloseButton(fn2))
				v13 = noOpt
			else
				v13 = if data.closeButtonEnabled then makeCloseButton(fn2) else noOpt
			end
		end

		local v14 = not (data.backButtonEnabled or v8)

		local fn2 = flyoutSidePanelIXP.isFlyoutSidePanelEnabled()
			and not v6
			and v14
			and not data.conversationId
			and function()
				local createElement = Roact.createElement
				local v16 = {
					titleText = v12,
					isRobloxLogoEnabled = false,
					isFlyoutEntrypointEnabled = 0,
					isAlternateEntryPointEnabled = 0
				}

				local v17 = if fFlagEnableHomeRobloxLogo then flyoutSidePanelIXP.isFlyoutSidePanelEnabled() else nil
				v16.isFlyoutEntrypointEnabled = v17

				v16.isAlternateEntryPointEnabled = flyoutSidePanelIXP.isAlternateEntryPointEnabled()
				return createElement(flyoutLeftHeader, v16)
			end
			or v13

		if data.shouldBoldHeader and fn2 == noOpt then
			fn2 = nil
		end

		local function fn3()
			local createElement = Roact.createElement
			local v17 = if fn2 ~= noOpt then fn2 else nil
			return createElement(HeaderBarTitleLeftAligned, {
				renderLeft = v17,
				renderRight = fn,
				titleText = v12,
				conversationId = data.conversationId,
				navigateToChatDetails = data.navigateToChatDetails,
				ignoreRightMargin = data.rightPaddingOverride ~= nil
			})
		end

		local udim = UDim.new(0, 12)
		local udim2 = UDim.new(0, 12)

		if data.leftPaddingOverride ~= nil then
			udim = UDim.new(0, data.leftPaddingOverride)
		end

		if data.rightPaddingOverride ~= nil then
			udim2 = UDim.new(0, data.rightPaddingOverride)
		end

		local v15

		if fFlagAppIaScrollAway and not v6 and AppNavBar.getScrollAwayEnabled() then
			v15 = visibilityControl.getHeaderBinding():map(function(p3)
				local v16 = (p3 - 1) * (screenProps + 36)
				return UDim2.new(0, 0, 0, v16)
			end)
		end

		local v16 = flyoutSidePanelIXP.isFlyoutSidePanelEnabled() and not v6 and v14

		if screenProps2 then
			local createElement = Roact.createElement
			local v18 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, screenProps),
				LayoutOrder = -1,
				ZIndex = fFlagAppIaScrollAway and 2 or nil,
				Position = 0
			}

			if not fFlagAppIaScrollAway then
				v15 = nil
			end

			v18.Position = v15

			local v20 = if v5 then Roact.createElement(ThemeBackground.ThemeBackgroundHeaderSlot) else nil
			return createElement("Frame", v18, {
				BackgroundSlot = v20,
				headerBar = withStyle(function(p3)
					local createElement2 = Roact.createElement
					local v23 = if not (data.conversationId or v16) then v12 else nil
					local v22 = {
						title = v23,
						barHeight = screenProps,
						renderLeft = 0,
						isSecondary = 0,
						renderCenter = 0,
						renderRight = 0,
						paddingLeft = 0,
						paddingRight = 0,
						isTitleCentered = 0,
						contentPaddingRight = 0,
						backgroundTransparency = 0
					}

					local v24 = if not data.conversationId then fn2 else nil
					v22.renderLeft = v24
					v22.isSecondary = data.isSecondary
					local v25 = if data.conversationId then fn3 else renderCenter
					v22.renderCenter = v25
					local v26 = if not data.conversationId then fn else nil
					v22.renderRight = v26
					v22.paddingLeft = udim
					v22.paddingRight = udim2
					v22.isTitleCentered = not data.isTitleLeftAligned
					v22.contentPaddingRight = UDim.new(0, 0)
					local v27

					if v5 then
						v27 = 1
					elseif not (fFlagAppIaScrollAway and not (v6 or data.isDialog)) then
						v27 = p3.Tokens.Color.None.Transparency
					end

					v22.backgroundTransparency = v27
					return createElement2(headerBar, v22)
				end)
			})
		else
			local createElement = Roact.createElement
			local v18 = {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, screenProps),
				LayoutOrder = -1,
				ZIndex = fFlagAppIaScrollAway and 2 or nil,
				Position = 0
			}

			if not fFlagAppIaScrollAway then
				v15 = nil
			end

			v18.Position = v15

			local v20 = if v5 then Roact.createElement(ThemeBackground.ThemeBackgroundHeaderSlot) else nil
			return createElement("Frame", v18, {
				BackgroundSlot = v20,
				headerBar = withStyle(function(p3)
					local createElement2 = Roact.createElement
					local v23 = if not (data.conversationId or v16) then v12 else nil
					local v22 = {
						title = v23,
						barHeight = screenProps,
						renderLeft = 0,
						isSecondary = 0,
						renderCenter = 0,
						renderRight = 0,
						paddingLeft = 0,
						paddingRight = 0,
						isTitleCentered = 0,
						contentPaddingRight = 0,
						backgroundTransparency = 0
					}

					local v24 = if not (data.conversationId or v14) then fn2 or nil else nil
					v22.renderLeft = v24
					v22.isSecondary = data.isSecondary
					local v25 = if data.conversationId then fn3 else renderCenter
					v22.renderCenter = v25
					local v26 = if not data.conversationId then fn else nil
					v22.renderRight = v26
					v22.paddingLeft = udim
					v22.paddingRight = udim2
					v22.isTitleCentered = not data.isTitleLeftAligned
					v22.contentPaddingRight = UDim.new(0, 0)
					local v27

					if v5 then
						v27 = 1
					elseif not (fFlagAppIaScrollAway and not (v6 or data.isDialog)) then
						v27 = p3.Tokens.Color.None.Transparency
					end

					v22.backgroundTransparency = v27
					return createElement2(headerBar, v22)
				end)
			})
		end
	end)
end
