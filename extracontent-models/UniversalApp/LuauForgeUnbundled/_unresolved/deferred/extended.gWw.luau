local CorePackages = game:GetService("CorePackages")
local IXPService = game:GetService("IXPService")
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)

local withStyle = UIBlox.Core.Style.withStyle
local cell = UIBlox.App.Table.Cell
local cellHeadDetail = UIBlox.App.Table.CellHeadDetail
local cellTailDescription = UIBlox.App.Table.CellTailDescription
local t = require(CorePackages.Packages.t)
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage

local module = require("@luauforge/bundled/fYr")

local gameDetailsSubpage = require("@luauforge/bundled/dDf").Modules.LuaApp.Analytics.Events.Games.GameDetailsEvents.GameDetailsSubpage

local module2 = require("@luauforge/bundled/fQv")

local fStringLuaAppBadgesSeeAllIxpLayer = require("@game/CorePackages/Workspace/Packages/SharedFlags").FStringLuaAppBadgesSeeAllIxpLayer

local fFlagLuaAppBadgesSeeAllLogExposure = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppBadgesSeeAllLogExposure

local fFlagEnableBlackbirdPageCloseCallback = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableBlackbirdPageCloseCallback

local function applyTokenScaling(p2, p3)
	return p2 * (p3.Stroke and p3.Stroke.Standard or 1)
end

local extended = Roact.PureComponent:extend("ExperienceInfoTableRow")

extended.validateProps = t.strictInterface({
	horizontalPadding = t.optional(t.number),
	infoName = t.string,
	infoData = t.string,
	infoIcon = t.optional(t.string),
	renderTextOverride = t.optional(t.callback),
	linkProps = t.optional(t.strictInterface({
		linkPage = t.optional(t.string),
		analyticsSubPage = t.string,
		rootPlaceId = t.string,
		eventIngest = t.table,
		navigate = t.callback,
		navigateProps = t.optional(t.any),
		onClose = t.optional(t.callback)
	})),
	externalLinkProps = t.optional(t.strictInterface({
		linkUrl = t.string,
		openLeaveRobloxAlert = t.callback,
		closeAlert = t.callback,
		linking = t.table,
		clickCallback = t.optional(t.callback)
	})),
	universeId = t.optional(t.string),
	testId = t.optional(t.string)
})

function extended:init()
	function self.onActivated()
		local externalLinkProps = self.props.externalLinkProps

		if externalLinkProps then
			externalLinkProps.openLeaveRobloxAlert(function()
				externalLinkProps.linking:openURL(externalLinkProps.linkUrl)
				externalLinkProps.closeAlert()
				local clickCallback = externalLinkProps.clickCallback

				if clickCallback then
					clickCallback()
				end
			end)
			return
		end

		local linkProps = self.props.linkProps

		if not linkProps then
			return
		end

		local infoName = self.props.infoName
		local linkPage = linkProps.linkPage
		local rootPlaceId = linkProps.rootPlaceId
		local analyticsSubPage = linkProps.analyticsSubPage
		local eventIngest = linkProps.eventIngest
		local navigate = linkProps.navigate
		local v5

		if linkProps.navigateProps then
			v5 = linkProps.navigateProps
		else
			v5 = { name = appPage.GenericWebPage, detail = linkPage, extraProps = 0 }

			local v6 = {
				title = infoName,
				transitionAnimation = module2.SlideInFromRight,
				onClose = 0
			}
			local v7 = if fFlagEnableBlackbirdPageCloseCallback then linkProps.onClose else nil
			v6.onClose = v7
			v5.extraProps = v6
		end

		gameDetailsSubpage(eventIngest, "GameInfoRow", rootPlaceId, analyticsSubPage, self.props.universeId)

		if
			module.FFlagIsSetupEnabled
			and (analyticsSubPage == "Developer" or analyticsSubPage == "Group")
		then
			module.logExposure()
		end

		if fFlagLuaAppBadgesSeeAllLogExposure and analyticsSubPage == "Badges" then
			IXPService:LogFlagLinkedUserLayerExposure(fStringLuaAppBadgesSeeAllIxpLayer)
		end

		navigate(v5)
	end
end

function extended.render(p2)
	local infoName = p2.props.infoName
	local infoData = p2.props.infoData
	local infoIcon = p2.props.infoIcon
	local testId = p2.props.testId

	local linkProps = p2.props.linkProps
	local externalLinkProps = p2.props.externalLinkProps
	local v5 = (linkProps or externalLinkProps) and true or false
	local renderTextOverride = p2.props.renderTextOverride

	return withStyle(function(p3)
		local createElement = Roact.createElement
		local newUDim2 = UDim2.new
		local tokens = p3.Tokens
		return createElement(cell, {
			size = newUDim2(1, 0, 0, 56 * (tokens.Stroke and tokens.Stroke.Standard or 1)),
			selectable = true,
			userInteractionEnabled = v5,
			onActivated = v5 and p2.onActivated or nil,
			horizontalPadding = p2.props.horizontalPadding,
			head = Roact.createElement(cellHeadDetail, {
				labelText = infoName,
				labelTextColor = p3.Theme.TextDefault,
				labelTextFont = p3.Tokens.Typography.BodyLarge
			}),
			tail = Roact.createElement(cellTailDescription, {
				text = infoData,
				textColor = p3.Theme.TextEmphasis,
				textFont = p3.Tokens.Typography.TitleLarge,
				renderTextOverride = renderTextOverride,
				showArrow = v5,
				infoIcon = infoIcon,
				testId = testId
			})
		})
	end)
end

return extended
