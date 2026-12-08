local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local BackButtonController = require(RobloxGui.Modules.Settings.BackButtonController)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)

local SideSheetTraversalButton = InExperienceSideSheet.SideSheetTraversalButton
local FFlagAddTraversalBackButton = CoreScriptsRoactCommon.Traversal.Flags.FFlagAddTraversalBackButton

local InGameMenuBackButton = Enum.AdTeleportMethod.InGameMenuBackButton

local function SideSheetTraversalButtonContainer(p)
	local state, setState = React.useState(BackButtonController.getTooltipText())

	React.useEffect(function()
		local flag = true
		BackButtonController.onTooltipTextReady(function()
			if flag then
				setState(BackButtonController.getTooltipText())
			end
		end)

		return function()
			flag = false
		end
	end, {})

	if SideSheetTraversalButton == nil then
		return nil
	end

	return React.createElement(SideSheetTraversalButton, {
		layoutOrder = p.layoutOrder,
		text = state,
		onActivated = function()
			BackButtonController.initiateBackButtonTeleport(InGameMenuBackButton)
		end
	})
end

if not FFlagAddTraversalBackButton and BackButtonController.hasReturnUniverse() and SideSheetTraversalButton ~= nil then
	return (React.memo(SideSheetTraversalButtonContainer))
end

return nil
