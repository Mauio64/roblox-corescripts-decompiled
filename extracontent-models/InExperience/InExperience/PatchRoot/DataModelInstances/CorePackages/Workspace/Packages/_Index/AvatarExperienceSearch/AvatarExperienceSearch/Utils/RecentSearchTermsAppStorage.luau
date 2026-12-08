local engineFeature = game:GetEngineFeature("AXMarketplaceRecentSearchesStorageKey")
local v = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")

local getLocalUserId = require(script.Parent.getLocalUserId)
local getAutocompleteQueryKey = require(script.Parent.getAutocompleteQueryKey)

local GetFIntAXMaxRecentSearchTerms = require(AvatarExperienceSearch.Flags.GetFIntAXMaxRecentSearchTerms)

local function getMockAppStorageService()
	return {
		storage = {},
		GetItem = function(self, p)
			return self.storage[p]
		end,
		SetItem = function(self, p, p2)
			self.storage[p] = p2
		end,
		Flush = function(self) end
	}
end

if not engineFeature then
	v = getMockAppStorageService()
end

local function getUserId() -- 2 equivalent calls inferred from this helper
	return getLocalUserId(Players) or "defaultUserId"
end

local function getTerms()
	local userId = getUserId() -- inferred equivalent call
	local item = v:GetItem("AXMarketplaceRecentSearches") or "{}"

	local terms = {}
	pcall(function()
		local jsonDecode = HttpService:JSONDecode(item)

		if jsonDecode.userId == userId then
			terms = jsonDecode.terms or {}
		end
	end)
	return terms
end

local function removeTerm(value: string)
	local terms = getTerms()

	for k, term in terms do
		if string.lower(term) == string.lower(value) then
			table.remove(terms, k)
			return terms
		end
	end

	return terms
end

local function saveTerms(terms) -- 2 equivalent calls inferred from this helper
	local userId = getUserId() -- inferred equivalent call
	pcall(function()
		local jsonEncode = HttpService:JSONEncode({ userId = userId, terms = terms })
		v:SetItem("AXMarketplaceRecentSearches", jsonEncode)
		v:Flush()
	end)
end

local RecentSearchTermsAppStorage = {}

function RecentSearchTermsAppStorage.__mockAppStorageService(p)
	v = p or getMockAppStorageService()
end

function RecentSearchTermsAppStorage.clearTerms()
	v:SetItem("AXMarketplaceRecentSearches", "{}")
	v:Flush()
end

function RecentSearchTermsAppStorage.getTerms()
	return getTerms()
end

function RecentSearchTermsAppStorage.removeTerm(p: string)
	if p == nil or p == "" then
		return getTerms()
	end

	local terms = removeTerm(p)
	saveTerms(terms) -- inferred equivalent call
	return terms
end

function RecentSearchTermsAppStorage.addTerm(p: string)
	if p == nil or p == "" then
		return getTerms()
	end

	local terms = removeTerm(p)
	table.insert(terms, 1, p)

	if #terms > GetFIntAXMaxRecentSearchTerms() then
		table.remove(terms)
	end

	saveTerms(terms) -- inferred equivalent call
	return terms
end

function RecentSearchTermsAppStorage.findTermsForQuery(value: string)
	local terms = getTerms()

	if value == nil or value == "" then
		return terms
	end

	local terms2 = {}

	for _, term in terms do
		if string.lower((string.sub(term, 1, (string.len(value))))) ~= string.lower(value) then
			continue
		end

		table.insert(terms2, term)
	end

	return terms2
end

function RecentSearchTermsAppStorage.findTermsForAutocompleteKey(list: string)
	local terms = getTerms()

	if list == nil or list == "" then
		return terms
	end

	local terms2 = {}

	for _, term in terms do
		local autocompleteQueryKey = getAutocompleteQueryKey(term)

		if autocompleteQueryKey and string.sub(autocompleteQueryKey, 1, #list) == list then
			table.insert(terms2, term)
		end
	end

	return terms2
end

return RecentSearchTermsAppStorage
