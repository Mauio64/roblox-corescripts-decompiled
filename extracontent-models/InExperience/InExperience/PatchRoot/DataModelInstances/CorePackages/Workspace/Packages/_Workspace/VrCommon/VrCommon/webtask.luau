local script = script

local WebTaskPage = require(script.WebTaskPage)
local isAvailable = require(script.isAvailable)
local openWebTask = require(script.openWebTask)

return {
	Page = { AccountInfo = WebTaskPage.AccountInfo },
	isAvailable = isAvailable,
	openWebTask = function(p, p2)
		return openWebTask(p, p2)
	end
}
