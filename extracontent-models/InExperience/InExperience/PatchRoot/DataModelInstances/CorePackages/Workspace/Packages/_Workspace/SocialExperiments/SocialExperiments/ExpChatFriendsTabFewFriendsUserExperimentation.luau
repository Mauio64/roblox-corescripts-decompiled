local IXPService = game:GetService("IXPService")

local defineFastString = game:DefineFastString(
	"ExpChatFriendsTabFewFriendsUserExperimentLayer",
	"ExperienceChat.FriendsTab.FewFriendsUser"
)

local flag = false

return {
	logExposure = function()
		if flag then
			return
		end

		flag = true

		pcall(function()
			IXPService:LogFlagLinkedUserLayerExposure(defineFastString)
		end)
	end
}
