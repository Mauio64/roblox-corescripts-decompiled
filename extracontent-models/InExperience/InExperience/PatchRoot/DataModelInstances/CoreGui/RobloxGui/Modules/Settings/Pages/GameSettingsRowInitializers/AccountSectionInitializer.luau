local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local settings = CoreGui:WaitForChild("RobloxGui").Modules.Settings
local Utility = require(settings.Utility)
local Theme = require(settings.Theme)
local onAccountManagementButtonActivated = require(settings.onAccountManagementButtonActivated)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local udim = UDim2.new(0.6, -10, 0, 35)
local udim2 = UDim2.new(0.4, 10, 0.5, 0)

return function(p, p2, p3, p4)
	local styledButton, v, v2 = Utility:MakeStyledButton(
		"AccountManagementButton",
		RobloxTranslator:FormatByKey("CommonUI.Messages.Action.View"),
		udim,
		function()
			onAccountManagementButtonActivated(p3, p4)
		end,
		p
	)

	v.Font = Theme.font(Enum.Font.SourceSans)
	styledButton.Size = udim
	styledButton.AnchorPoint = Vector2.new(0, 0.5)
	styledButton.Position = udim2

	p.AccountManagementFrame = Utility:AddNewRowObject(
		p,
		RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AccountManagement"),
		styledButton,
		nil,
		nil,
		RobloxTranslator:FormatByKey("CoreScripts.InGameMenu.GameSettings.AccountManagementDescription")
	)

	p.AccountManagementFrame.LayoutOrder = p2.AccountManagementFrame
	v2(p.AccountManagementFrame)

	return p.AccountManagementFrame, styledButton
end
