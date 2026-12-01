local experimentCacheManager = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialExperiments/ExperimentCacheManager").ExperimentCacheManager

local defineFastString = game:DefineFastString(
	"ExpChatOpenChatWindowHasChatAccessExperimentLayer",
	"User.Communication.OpenChatWindow.HasChatAccess.UserId"
)

local flag = false

return {
	logExposure = function()
		if flag then
			return
		end

		flag = true

		pcall(function()
			experimentCacheManager.default:logLayerExposure(defineFastString)
		end)
	end
}
