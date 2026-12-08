local module = require("@luauforge/bundled/gCJ")
local module2 = require("@luauforge/bundled/gCK")
local module3 = require("@luauforge/bundled/gCU")
local useLocalization = require("@luauforge/bundled/gCO").Hooks.useLocalization
local module4 = require("@luauforge/bundled/gDp")
local renderer = module4.Renderer
local prepareRichTextCopy = module4.prepareRichTextCopy

local createLegalLinkRenderer = module3.Utils.createLegalLinkRenderer
local fFlagGameLandingPageM2Refresh = require("@luauforge/bundled/gCV").FFlagGameLandingPageM2Refresh

local view = module2.View
local useTokens = module2.Hooks.useTokens

local function GameLandingPageCreateAccountLink(p2)
	local v5 = useTokens()
	local v6 = useLocalization({
		createAccountText = {
			fFlagGameLandingPageM2Refresh and "Authentication.Login.Label.DontHaveARobloxAccountCreateOne" or "Authentication.Login.Label.DontHaveAnAccountCreateOne",
			startTag = "<a href=\"create-account\">",
			endTag = "</a>"
		}
	})

	local v7 = module.useCallback(function(p3)
		if p3 == "create-account" then
			p2.onCreateAccount()
		end
	end, { p2.onCreateAccount })

	local v8 = module.useMemo(function()
		return { LINK = createLegalLinkRenderer(v7) }
	end, { v7 })

	local v9 = module.useMemo(function()
		return prepareRichTextCopy(v6.createAccountText)
	end, { v6.createAccountText })
	local v10

	if fFlagGameLandingPageM2Refresh then
		v10 = v5.Typography.LabelMedium
	else
		v10 = v5.Typography.LabelLarge
	end

	local v11 = { Font = v10.Font, FontSize = v10.FontSize, LineHeight = 1 }

	return module.createElement(view, {
		tag = {
			["col align-x-center size-full-0 auto-y"] = true,
			["align-y-center"] = fFlagGameLandingPageM2Refresh
		},
		LayoutOrder = p2.LayoutOrder,
		padding = not fFlagGameLandingPageM2Refresh and {
			top = UDim.new(0, v5.Size.Size_400),
			bottom = UDim.new(0, v5.Size.Size_400)
		} or nil,
		sizeConstraint = fFlagGameLandingPageM2Refresh and {
			MinSize = Vector2.new(0, v5.Size.Size_1000)
		} or nil,
		testId = "game-landing-page-create-account"
	}, {
		Line = module.createElement(renderer, {
			text = v9,
			renderers = v8,
			textStyle = v5.Color.Content.Emphasis,
			fontStyle = v11,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			wrapperProps = {
				tag = "size-full-0 auto-y",
				testId = "game-landing-page-create-account-link"
			}
		})
	})
end

return GameLandingPageCreateAccountLink
