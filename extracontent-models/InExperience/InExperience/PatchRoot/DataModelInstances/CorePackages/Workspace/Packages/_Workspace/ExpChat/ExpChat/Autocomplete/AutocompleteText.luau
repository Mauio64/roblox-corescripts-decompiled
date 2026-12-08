local ExpChat = script:FindFirstAncestor("ExpChat")
local Autocomplete = script:FindFirstAncestor("Autocomplete")
local FFlagExpChatAutocompleteSortedIndex = require(ExpChat.Flags.FFlagExpChatAutocompleteSortedIndex)
local SortedPrefixIndex = require(Autocomplete.SortedPrefixIndex)
local Trie = require(Autocomplete.Trie.Trie)

local AutocompleteText = {}
AutocompleteText.__index = AutocompleteText

function AutocompleteText.new(callback)
	local v = {}
	setmetatable(v, AutocompleteText)
	local trie

	if FFlagExpChatAutocompleteSortedIndex then
		trie = SortedPrefixIndex.new()
	else
		trie = Trie.new()
	end

	v.trie = trie
	v.trie = callback(v)

	if FFlagExpChatAutocompleteSortedIndex then
		v.trie:finalize()
	end

	return v
end

function AutocompleteText.getResults(p, p2: string, callback)
	local autocomplete = p.trie:autocomplete(p2)

	if callback then
		return callback(autocomplete)
	end

	return autocomplete
end

return AutocompleteText
