local Players = game:GetService("Players")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiCoreSystem")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiSharedUtilities")

local chatConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatConstants")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local GetBuildPromptDraftStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildPromptDraftStore")
local BuildInspirationConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationConstants")
local BuildInspirationPageScopeFields = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationPageScopeFields")

local usePageScopeRef = SduiSharedUtilities.usePageScopeRef

local function usePageScopeFunction(p2, p3, p4)
	React.useEffect(function()
		if p2 == nil or p4 == nil then
			return nil
		end

		p2.set(p3, function()
			return p4
		end)

		return function()
			if p2.get(p3) == p4 then
				p2.set(p3, nil)
			end
		end
	end, { p2, p3, p4 })
end

local function useBuildInspirationPageScope(p2, p3)
	local v5 = usePageScopeRef(p2)
	local onOpenChat = p3.onOpenChat

	local v6 = React.useMemo(function()
		if onOpenChat == nil then
			return nil
		end

		return function(p4)
			GetBuildPromptDraftStore().queueDraft({ text = p4 })
			local v8 = {
				experienceName = chatConstants.BUILD_CHAT_PAGE_TITLE,
				isNewGameTarget = true,
				creatorName = 0
			}

			local v9 = if Players.LocalPlayer then Players.LocalPlayer.Name else nil
			v8.creatorName = v9
			onOpenChat(v8, BuildInspirationConstants.ChatOpenSource)
		end
	end, { onOpenChat })

	local openChatWithPrompt = BuildInspirationPageScopeFields.OpenChatWithPrompt
	React.useEffect(function()
		if v5 == nil or v6 == nil then
			return nil
		end

		v5.set(openChatWithPrompt, function()
			return v6
		end)

		return function()
			if v5.get(openChatWithPrompt) == v6 then
				v5.set(openChatWithPrompt, nil)
			end
		end
	end, { v5, openChatWithPrompt, v6 })

	local openSeeMore = BuildInspirationPageScopeFields.OpenSeeMore
	local onOpenSeeMore = p3.onOpenSeeMore
	React.useEffect(function()
		if v5 == nil or onOpenSeeMore == nil then
			return nil
		end

		v5.set(openSeeMore, function()
			return onOpenSeeMore
		end)

		return function()
			if v5.get(openSeeMore) == onOpenSeeMore then
				v5.set(openSeeMore, nil)
			end
		end
	end, { v5, openSeeMore, onOpenSeeMore })
end

return useBuildInspirationPageScope
