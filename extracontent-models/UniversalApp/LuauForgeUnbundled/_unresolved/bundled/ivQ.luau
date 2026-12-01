local module = require("@luauforge/bundled/epD")
local module2 = require("@luauforge/bundled/epE")

return function(p2, p3)
	return function(object)
		object:dispatch(module2(module.SurveyPrompt, {
			continueFunc = p2,
			closeFunc = p3
		}))
	end
end
