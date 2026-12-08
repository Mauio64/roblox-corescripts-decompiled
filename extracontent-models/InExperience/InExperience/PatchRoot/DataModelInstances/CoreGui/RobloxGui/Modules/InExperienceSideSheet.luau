local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local VoiceStateContext = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local TopBar = require(RobloxGui.Modules.TopBar)
local SideSheetTraversalButtonContainer

if InExperienceSideSheet.Flags.FFlagMoveTraversalButtonToSideSheet then
	SideSheetTraversalButtonContainer = require(script.SideSheetTraversalButtonContainer)
else
	SideSheetTraversalButtonContainer = nil
end

local function createSideSheet()
	return InExperienceSideSheet.createSideSheet(
		{ VoiceStateContext.Provider },
		{ ChatSelector = ChatSelector, TraversalButton = SideSheetTraversalButtonContainer },
		TopBar.store
	)
end

if InExperienceSideSheet.Flags.FIntSideSheetLoadBehavior == InExperienceSideSheet.Constants.SideSheetLoadBehavior.Startup then
	return (createSideSheet())
end

InExperienceSideSheet.scheduleSideSheetCreation(createSideSheet)

return nil
