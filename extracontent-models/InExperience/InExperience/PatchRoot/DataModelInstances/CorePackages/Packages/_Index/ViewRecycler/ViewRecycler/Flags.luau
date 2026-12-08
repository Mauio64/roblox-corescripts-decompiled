local defineFastFlag = game:DefineFastFlag("ViewRecyclerReact08", false)
local defineFastFlag2 = game:DefineFastFlag("ViewRecyclerReact084", false)
local defineFastFlag3 = game:DefineFastFlag("ViewRecyclerReact085", false)

return table.freeze({
	FFlagViewRecyclerReact08 = defineFastFlag,
	FFlagViewRecyclerReact084 = defineFastFlag and defineFastFlag2,
	FFlagViewRecyclerReact085 = defineFastFlag and defineFastFlag2 and defineFastFlag3
})
