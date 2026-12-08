require("@luauforge/deferred/gQN")

local module = require("@luauforge/deferred/gQQ")

local view = require("@luauforge/deferred/gQR").View

local usePageAnalytics = require("@luauforge/deferred/gQS").usePageAnalytics
local usePageNavigation = require("@luauforge/deferred/gQW").usePageNavigation
local useDispatch = require("@luauforge/deferred/gRt").Hooks.RoactRodux.useDispatch

local function CtaButtonsContainer(p2)
	local v5 = usePageNavigation()
	local v6 = usePageAnalytics()
	local v7 = useDispatch()

	local currentCtaComponent = v5.CurrentCtaComponent

	if currentCtaComponent then
		return module.createElement(
			view,
			{
				tag = "size-full-0 auto-y col gap-medium padding-x-xxlarge padding-bottom-xxlarge padding-top-medium"
			},
			module.createElement(currentCtaComponent, {
				key = v5.currentPageName,
				moderationDetail = p2.moderationDetail,
				dispatch = v7,
				LogoutThunk = p2.LogoutThunk,
				goToNextPage = v5.goToNextPage,
				sendPageEvent = v6.sendPageEvent,
				hasNavigatedForward = v5.hasNavigatedForward
			})
		)
	end

	return nil
end

return module.memo(CtaButtonsContainer)
