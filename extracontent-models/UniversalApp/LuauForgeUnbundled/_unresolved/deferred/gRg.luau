require("@luauforge/deferred/gQN")

local EVENT_TYPES = require("@luauforge/deferred/gQL").Constants.EVENT_TYPES

local module = require("@luauforge/deferred/gQQ")
local useCallback = module.useCallback

local module2 = require("@luauforge/deferred/gQR")
local link = module2.Link
local inputSize = module2.Enums.InputSize
local textOverflow = module2.Enums.TextOverflow

local module3 = require("@luauforge/deferred/gQV")
local useNotApprovedPageContext = require("@luauforge/deferred/gRh").useNotApprovedPageContext
local module4 = require("@luauforge/deferred/gRp")

local function AppealsProcessLink(props)
	local translations = useNotApprovedPageContext().translations
	local appealsProcessUrl = props.moderationDetail.appealsProcessUrl

	local v5 = module4(
		(not appealsProcessUrl or appealsProcessUrl == "") and "https://en.help.roblox.com/hc/en-us/articles/360000245263-Appeal-Your-Content-Moderation" or appealsProcessUrl,
		translations.viewAppealGuidelinesLink
	)

	local v6 = useCallback(function()
		module3({ eventType = EVENT_TYPES.AppealsProcessClicked })
		v5()
	end, { v5 })

	return module.createElement(link, {
		text = translations.viewAppealGuidelinesLink,
		onActivated = v6,
		size = props.size or inputSize.Medium,
		hasUnderline = true,
		textOverflow = textOverflow.Wrap,
		LayoutOrder = props.layoutOrder,
		testId = "appeals-process"
	})
end

return module.memo(AppealsProcessLink)
