local SideSheetSystemScrimPolicy = {}

function SideSheetSystemScrimPolicy.shouldShowSystemScrim(flag: boolean, flag2: boolean, flag3: boolean)
	return flag or flag2 or flag3
end

function SideSheetSystemScrimPolicy.getScrimTapAction(flag: boolean, flag2: boolean, flag3: boolean): string
	if flag then
		return "Resume"
	end

	if flag2 then
		return "CloseSideSheet"
	end

	return if flag3 then "CloseStandaloneChat" else "Ignore"
end

return SideSheetSystemScrimPolicy
