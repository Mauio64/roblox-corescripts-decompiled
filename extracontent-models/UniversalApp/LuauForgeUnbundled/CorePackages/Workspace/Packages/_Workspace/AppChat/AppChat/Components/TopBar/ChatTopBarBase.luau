local FFlagAppChatFoundationHeaderBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatFoundationHeaderBar")

local FFlagAppChatFoundationHeaderBarPageMarginInset = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatFoundationHeaderBarPageMarginInset")
local FFlagAppChatPerfTracking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatPerfTracking")
local AppChatPerfTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/AppChatPerfTracker")
local createBackFunc = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/TopBar/createBackFunc")
local makeRightAlignedClose = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/TopBar/makeRightAlignedClose")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local useTokens = Foundation.Hooks.useTokens
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Localization").Hooks.useLocalization
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UIBlox")
local useStyle = UIBlox.Core.Style.useStyle
local AppNavBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppNavBar")
local visibilityControl = AppNavBar.VisibilityControl
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags")
local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagAlignSideSheetWindowCloseRight = SharedFlags.FFlagAlignSideSheetWindowCloseRight

local headerBar = UIBlox.App.Bar.HeaderBar
local headerBar2 = Foundation.HeaderBar
local AppHeaderBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppHeaderBar")
local GetTopBarStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetTopBarStore")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact")
local ThemeBackground = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ThemeBackground")
local FFlagAppThemeHalloween2026ChatBackground = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppThemeHalloween2026ChatBackground")

local useSignalState = SignalsReact.useSignalState

local function noOp(): nil
	return nil
end

local function createFoundationTitle(headerText, shouldBoldHeader, isTitleLeftAligned)
	if headerText and headerText ~= "" then
		return React.createElement(Foundation.Text, {
			Text = headerText,
			LayoutOrder = 1,
			tag = {
				["auto-xy text-no-wrap text-truncate-end content-emphasis"] = true,
				["text-heading-large"] = shouldBoldHeader == true,
				["text-heading-medium"] = not shouldBoldHeader,
				shrink = not isTitleLeftAligned
			}
		})
	end

	return nil
end

local function resolveSideRenderers(props, data)
	local v5 = if props.renderRight then props.renderRight else noOp

	if data.renderCenter then
		return nil, nil
	end

	if props.renderLeft then
		return props.renderLeft, v5
	end

	local v6 = createBackFunc(data.backFuncParams)

	if data.backButtonEnabled then
		return data.makeBackButton(v6), v5
	end

	if data.closeButtonEnabled and not data.wideMode then
		return nil, makeRightAlignedClose(props.renderRight, data.makeCloseButton(v6))
	end

	if data.closeButtonEnabled then
		return data.makeCloseButton(v6), v5
	end

	return noOp, v5
end

local function ChatTopBarBase(props)
	React.useEffect(function()
		if FFlagAppChatPerfTracking then
			AppChatPerfTracker.finish(AppChatPerfTracker.Events.TopBarRenderInterval)
		end
	end, {})

	local screenName = props.screenName
	local navigation = props.navigation

	local v5 = useSignalState((GetTopBarStore(false).getScreenTopBar(screenName)))

	local v6 = if fFlagAppIaScrollAway then navigation.getScreenProps("isInExperience", false) else nil
	local screenProps = navigation.getScreenProps("topBarHeight", 0)
	local screenProps2 = navigation.getScreenProps("navigateToRootStack", nil)
	local v7

	if fFlagAlignSideSheetWindowCloseRight then
		v7 = navigation.getScreenProps("wideMode", false)
	end

	local headerText = v5.headerText or {}
	local backButtonEnabled = v5.backButtonEnabled
	local closeButtonEnabled = v5.closeButtonEnabled
	local isRoot = v5.isRoot
	local shouldBoldHeader = v5.shouldBoldHeader
	local isTitleLeftAligned = v5.isTitleLeftAligned
	local v8 = v5.leftPaddingOverride
	local v9 = v5.rightPaddingOverride
	local closeInputBar = v5.closeInputBar
	local isSecondary = v5.isSecondary

	local makeBackButton = AppHeaderBar.makeBackButton
	local makeCloseButton = AppHeaderBar.makeCloseButton

	local v12 = if headerText.shouldLocalize then headerText.raw or nil else nil
	local v13 = useLocalization({ headerText = v12 })

	local headerText2 = headerText.shouldLocalize and v13.headerText or headerText.raw or ""

	local v14 = useStyle()
	local v15 = useTokens()

	local renderCenter = if props.renderCenter then props.renderCenter else nil
	local v16, v17

	if fFlagAlignSideSheetWindowCloseRight then
		v16, v17 = resolveSideRenderers(props, {
			renderCenter = renderCenter,
			backButtonEnabled = backButtonEnabled,
			closeButtonEnabled = closeButtonEnabled,
			wideMode = v7,
			backFuncParams = {
				navigation = navigation,
				navigateToRootStack = screenProps2,
				isRoot = isRoot,
				closeInputBar = closeInputBar
			},
			makeBackButton = makeBackButton,
			makeCloseButton = makeCloseButton
		})
	else
		v17 = if props.renderRight then props.renderRight else noOp

		if renderCenter then
			v17 = nil
		end

		if not renderCenter then
			if props.renderLeft then
				v16 = props.renderLeft
			else
				local v18 = createBackFunc({
					navigation = navigation,
					navigateToRootStack = screenProps2,
					isRoot = isRoot,
					closeInputBar = closeInputBar
				})

				if backButtonEnabled then
					v16 = makeBackButton(v18)
				else
					v16 = if closeButtonEnabled then makeCloseButton(v18) else noOp
				end
			end
		end
	end

	local v18 = not backButtonEnabled and not closeButtonEnabled and renderCenter == nil

	if shouldBoldHeader and v16 == noOp then
		v16 = nil
	end

	local medium = v15.Padding.Medium
	local newUDim = UDim.new

	if v8 == nil then
		v8 = medium
	end

	local udim = newUDim(0, v8)
	local newUDim2 = UDim.new

	if v9 == nil then
		v9 = medium
	end

	local udim2 = newUDim2(0, v9)
	local v21

	if fFlagAppIaScrollAway and not v6 and AppNavBar.getScrollAwayEnabled() then
		v21 = visibilityControl.getHeaderBinding():map(function(p2)
			local v22 = (p2 - 1) * (screenProps + 36)
			return UDim2.new(0, 0, 0, v22)
		end)
	end

	if renderCenter then
		v16 = nil
	elseif not (props.renderLeft or screenProps2) and (v18 or not v16) then
		v16 = nil
	end

	if renderCenter or props.hideTitle then
		headerText2 = nil
	end

	local v22 = if FFlagAppThemeHalloween2026ChatBackground then ThemeBackground.useThemeBackground() else nil

	if FFlagAppChatFoundationHeaderBar then
		local v23 = createFoundationTitle(headerText2, shouldBoldHeader, isTitleLeftAligned)
		local v24 = if v16 then v16() else nil
		local v25 = if isTitleLeftAligned then v23 else nil

		if renderCenter then
			v23 = renderCenter()
		elseif isTitleLeftAligned then
			v23 = nil
		end

		local v26 = if v17 then v17() else nil
		local v27 = v22 == nil and (fFlagAppIaScrollAway and not v6)

		local createElement = React.createElement
		local root = headerBar2.Root

		local v30 = if v24 or v25 then React.createElement(headerBar2.Leading, nil, {
			leftContent = v24,
			title = v25
		}) else nil

		local v31 = if v23 then React.createElement(headerBar2.Content, nil, {
			centerContent = v23
		}) else nil

		local v32 = if v26 then React.createElement(headerBar2.Trailing, nil, {
			rightContent = v26
		}) else nil
		local element = createElement(root, {
			hasBackground = v27 and not FFlagAppChatFoundationHeaderBarPageMarginInset
		}, { Leading = v30, Content = v31, Trailing = v32 })
		local v33

		if FFlagAppChatFoundationHeaderBarPageMarginInset then
			local v34 = udim.Offset - medium
			local v35 = udim2.Offset - medium
			v33 = React.createElement(Foundation.View, {
				Position = UDim2.fromOffset(v34, 0),
				Size = UDim2.new(1, -(v34 + v35), 1, 0)
			}, { headerBar = element })
		end

		local createElement2 = React.createElement
		local view = Foundation.View
		local v34 = {
			tag = FFlagAppChatFoundationHeaderBarPageMarginInset and { ["bg-surface-0"] = v27 } or nil,
			Size = UDim2.new(1, 0, 0, screenProps),
			LayoutOrder = -1,
			ZIndex = fFlagAppIaScrollAway and 2 or nil,
			Position = 0
		}

		if not fFlagAppIaScrollAway then
			v21 = nil
		end

		v34.Position = v21

		local v36 = if v22 then React.createElement(ThemeBackground.ThemeBackgroundHeaderSlot) else nil

		if v33 then
			element = nil
		end

		return createElement2(view, v34, {
			BackgroundSlot = v36,
			headerBar = element,
			headerBarInset = v33
		})
	else
		local createElement = React.createElement
		local view = Foundation.View
		local v23 = {
			tag = "size-full-0",
			Size = UDim2.new(1, 0, 0, screenProps),
			LayoutOrder = -1,
			ZIndex = fFlagAppIaScrollAway and 2 or nil,
			Position = 0
		}

		if not fFlagAppIaScrollAway then
			v21 = nil
		end

		v23.Position = v21

		local v25 = if v22 then React.createElement(ThemeBackground.ThemeBackgroundHeaderSlot) else nil

		local createElement2 = React.createElement
		local v27 = {
			title = headerText2,
			barHeight = screenProps,
			renderLeft = v16,
			isSecondary = isSecondary,
			renderCenter = renderCenter,
			renderRight = v17,
			paddingLeft = udim,
			paddingRight = udim2,
			isTitleCentered = not isTitleLeftAligned,
			contentPaddingRight = UDim.new(0, 0),
			backgroundTransparency = 0
		}
		local v28

		if v22 then
			v28 = 1
		elseif not (fFlagAppIaScrollAway and not v6) then
			v28 = v14.Tokens.Color.None.Transparency
		end

		v27.backgroundTransparency = v28
		return createElement(view, v23, {
			BackgroundSlot = v25,
			headerBar = createElement2(headerBar, v27)
		})
	end
end

return ChatTopBarBase
