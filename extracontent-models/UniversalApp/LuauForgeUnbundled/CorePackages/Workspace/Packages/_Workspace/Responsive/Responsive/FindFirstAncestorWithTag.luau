function LUAUWEAVE_MODULE_GLOBALS_Ag_FindFirstAncestorWithTag(instance, tag)
	if instance == nil then
		return nil
	end

	if instance:HasTag(tag) then
		return instance
	end

	return LUAUWEAVE_MODULE_GLOBALS_Ag_FindFirstAncestorWithTag(instance.Parent, tag)
end

return LUAUWEAVE_MODULE_GLOBALS_Ag_FindFirstAncestorWithTag
