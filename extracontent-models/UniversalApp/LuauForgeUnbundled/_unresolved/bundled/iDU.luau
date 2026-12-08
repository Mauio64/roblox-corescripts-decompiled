local module = require("@luauforge/bundled/ezM")
local module2 = require("@luauforge/bundled/ezN")

return function(p2, p3)
	return function(object)
		object:dispatch(module2(module.SurveyPrompt, {
			continueFunc = p2,
			closeFunc = p3
		}))
	end
end
