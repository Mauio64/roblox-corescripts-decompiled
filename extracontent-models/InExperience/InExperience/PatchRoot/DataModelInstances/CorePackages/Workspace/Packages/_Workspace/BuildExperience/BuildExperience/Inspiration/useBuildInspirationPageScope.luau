local Players = game:GetService("Players")

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)
require(parent.SduiCoreSystem)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)

local chatConstants = require(BuildExperience.Chat.chatConstants)
require(BuildExperience.Chat.chatTypes)
local GetBuildPromptDraftStore = require(BuildExperience.Stores.GetBuildPromptDraftStore)
local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local BuildInspirationPageScopeFields = require(script.Parent.BuildInspirationPageScopeFields)

local usePageScopeRef = SduiSharedUtilities.usePageScopeRef

local function usePageScopeFunction(p, p2: string, p3) -- 2 equivalent calls inferred from this helper
	React.useEffect(function()
		if p == nil or p3 == nil then
			return nil
		end

		p.set(p2, function()
			return p3
		end)

		return function()
			if p.get(p2) == p3 then
				p.set(p2, nil)
			end
		end
	end, { p, p2, p3 })
end

local function useBuildInspirationPageScope(p: string, p2)
	local v = usePageScopeRef(p)
	local onOpenChat = p2.onOpenChat

	local v2 = React.useMemo(function()
		if onOpenChat == nil then
			return nil
		end

		return function(text: string)
			GetBuildPromptDraftStore().queueDraft({ text = text })
			local v2 = {
				experienceName = chatConstants.BUILD_CHAT_PAGE_TITLE,
				isNewGameTarget = true,
				creatorName = 0
			}
			local creatorName

			if Players.LocalPlayer then
				creatorName = Players.LocalPlayer.Name
			end

			v2.creatorName = creatorName
			onOpenChat(v2, BuildInspirationConstants.ChatOpenSource)
		end
	end, { onOpenChat })

	usePageScopeFunction(v, BuildInspirationPageScopeFields.OpenChatWithPrompt, v2) -- inferred equivalent call
	usePageScopeFunction(v, BuildInspirationPageScopeFields.OpenSeeMore, p2.onOpenSeeMore) -- inferred equivalent call
end

return useBuildInspirationPageScope
