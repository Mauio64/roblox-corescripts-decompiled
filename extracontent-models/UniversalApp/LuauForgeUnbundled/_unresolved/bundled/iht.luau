local module = require("@luauforge/bundled/igH")
local userActivationSignupPageState = module.Enums.UserActivationSignupPageState
require("@luauforge/bundled/igG")
local module2 = require("@luauforge/bundled/ihu")

local module3 = require("@luauforge/bundled/ihv")
local module4 = require("@luauforge/bundled/ihH")
local module5 = require("@luauforge/bundled/ihT")
local module6 = require("@luauforge/bundled/ihU")

local module7 = require("@luauforge/bundled/iib")

local module8 = require("@luauforge/bundled/ihV")
local namespace = module.Enums.Namespace

return function()
	local v6 = module3

	local v8 = module7

	local v10 = module4

	local v12 = module5

	local v14 = module6
	return {
		{
			[userActivationSignupPageState.EnterBirthday] = function(p2)
				local joined = module8.Dictionary.join(p2, {
					namespace = namespace.MultiPageSignup
				})

				return module2.createElement(v6, joined)
			end
		},
		{
			[userActivationSignupPageState.NonInteractiveStoreUserAgreements] = function(p2)
				local joined = module8.Dictionary.join(p2, {
					namespace = namespace.MultiPageSignup
				})

				return module2.createElement(v8, joined)
			end
		},
		{
			[userActivationSignupPageState.EnterUserIdentifier] = function(p2)
				local joined = module8.Dictionary.join(p2, {
					namespace = namespace.MultiPageSignup
				})

				return module2.createElement(v10, joined)
			end
		},
		{
			[userActivationSignupPageState.AddAuthMethod] = function(p2)
				local joined = module8.Dictionary.join(p2, {
					namespace = namespace.MultiPageSignup
				})

				return module2.createElement(v12, joined)
			end
		},
		{
			[userActivationSignupPageState.SelectGender] = function(p2)
				local joined = module8.Dictionary.join(p2, {
					namespace = namespace.MultiPageSignup
				})

				return module2.createElement(v14, joined)
			end
		}
	}
end
