local module = require("@luauforge/bundled/gwp")

local module2 = require("@luauforge/bundled/gOP")
local module3 = require("@luauforge/bundled/gBU")
require("@luauforge/bundled/gAo")
local module4 = require("@luauforge/bundled/gOV")
local module5 = require("@luauforge/bundled/gPa")

local function CrossDeviceMagicSignInCard(props)
	local v5 = module5(props.state, props.dispatch)

	local createElement = module.createElement
	local v7 = {
		card = v5.card,
		onBack = v5.onBack,
		onQuickSignInApproved = v5.onQuickSignInApproved,
		quickSignInErrorText = v5.quickSignInErrorText,
		renderQrPane = 0,
		switchAccount = 0,
		defaultRef = 0,
		containerRef = 0
	}
	local v8 = if v5.showsQr then props.renderQrPane else nil
	v7.renderQrPane = v8
	v7.switchAccount = props.switchAccount
	v7.defaultRef = props.defaultRef
	v7.containerRef = props.containerRef
	return createElement(module2, v7)
end

local function CrossDeviceMagicSignInContainer(props)
	local v5, v6 = module.useReducer(module4.reduce, module4.initialState)

	local v7 = module.useMemo(function()
		return {
			goBack = function()
				v6({ type = "Open", page = "landing" })
			end
		}
	end, { v6 })

	return module.createElement(module3, {
		parentNavigation = v7,
		monoDeps = props.monoDeps
	}, {
		CrossDeviceMagicSignIn = module.createElement(CrossDeviceMagicSignInCard, {
			state = v5,
			dispatch = v6,
			renderQrPane = props.renderQrPane,
			switchAccount = props.switchAccount,
			defaultRef = props.defaultRef,
			containerRef = props.containerRef
		})
	})
end

return CrossDeviceMagicSignInContainer
