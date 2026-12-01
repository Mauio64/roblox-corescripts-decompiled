function LUAUFORGE_MODULE_GLOBALS_yF_FindFirstAncestorWithTag(instance, tag)
	if instance == nil then
		return nil
	end

	if instance:HasTag(tag) then
		return instance
	end

	return LUAUFORGE_MODULE_GLOBALS_yF_FindFirstAncestorWithTag(instance.Parent, tag)
end

return LUAUFORGE_MODULE_GLOBALS_yF_FindFirstAncestorWithTag
