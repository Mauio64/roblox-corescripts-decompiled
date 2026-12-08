local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")

local parent = AvatarExperienceSearch.Parent
local AXCommon = require(parent.AXCommon)

local SafeAppStorageService = AXCommon.Lib.SafeAppStorageService
local getLocalUserId = require(script.Parent.getLocalUserId)
local getAutocompleteQueryKey = require(script.Parent.getAutocompleteQueryKey)
local MarketplaceQueryNormalizer = require(script.Parent.MarketplaceQueryNormalizer)

local GetFIntAXMaxRecentSearchTerms = require(AvatarExperienceSearch.Flags.GetFIntAXMaxRecentSearchTerms)

local function getUserId() -- 2 equivalent calls inferred from this helper
	return getLocalUserId(Players) or "defaultUserId"
end

local function createRecentSearchTermsStorage(p: string, p2)
	local v

	if p2 then
		v = p2.useMemoryStorage == true
	else
		v = false
	end

	local function getTerms()
		local userId = getUserId() -- inferred equivalent call
		local item = SafeAppStorageService.getItem(p, v)
		local v2 = (not item or item == "") and "{}" or item
		local terms = {}
		local success, result = pcall(function()
			local jsonDecode = HttpService:JSONDecode(v2)

			if jsonDecode.userId == userId then
				terms = jsonDecode.terms or {}
			end
		end)

		if success == false then
			warn(`createRecentSearchTermsStorage({p}) getTerms JSONDecode error: {result}`)
		end

		return terms
	end

	local function getTermsWithout(p3: string)
		local terms = getTerms()
		local autocompleteQueryKey = getAutocompleteQueryKey(p3)

		if autocompleteQueryKey == nil then
			return terms
		end

		for k, term in terms do
			if getAutocompleteQueryKey(term) == autocompleteQueryKey then
				table.remove(terms, k)
				return terms
			end
		end

		return terms
	end

	local function saveTerms(termsWithout) -- 2 equivalent calls inferred from this helper
		local userId = getUserId() -- inferred equivalent call
		local success, result = pcall(function()
			local jsonEncode = HttpService:JSONEncode({ userId = userId, terms = termsWithout })
			SafeAppStorageService.setItem(p, jsonEncode, v)
			SafeAppStorageService.flush()
		end)

		if success == false then
			warn(`createRecentSearchTermsStorage({p}) saveTerms JSONEncode error: {result}`)
		end
	end

	local function addTerm(p3: string)
		if p3 == nil or p3 == "" then
			return getTerms()
		end

		local queryWhitespace = MarketplaceQueryNormalizer.normalizeQueryWhitespace(p3)

		if queryWhitespace == nil or getAutocompleteQueryKey(queryWhitespace) == nil then
			return getTerms()
		end

		local termsWithout = getTermsWithout(queryWhitespace)
		table.insert(termsWithout, 1, queryWhitespace)

		if #termsWithout > GetFIntAXMaxRecentSearchTerms() then
			table.remove(termsWithout)
		end

		saveTerms(termsWithout) -- inferred equivalent call
		return termsWithout
	end

	local function removeTerm(p3: string)
		if p3 == nil or p3 == "" then
			return getTerms()
		end

		local termsWithout = getTermsWithout(p3)
		saveTerms(termsWithout) -- inferred equivalent call
		return termsWithout
	end

	local function findTermsForQuery(p3: string)
		local terms = getTerms()

		if p3 == nil or p3 == "" then
			return terms
		end

		local autocompleteQueryKey = getAutocompleteQueryKey(p3)

		if autocompleteQueryKey == nil then
			return terms
		end

		local terms2 = {}

		for _, term in terms do
			local autocompleteQueryKey2 = getAutocompleteQueryKey(term)

			if
				autocompleteQueryKey2
				and string.sub(autocompleteQueryKey2, 1, #autocompleteQueryKey) == autocompleteQueryKey
			then
				table.insert(terms2, term)
			end
		end

		return terms2
	end

	local function clearTerms()
		SafeAppStorageService.setItem(p, "{}", v)
		SafeAppStorageService.flush()
	end

	return {
		getTerms = getTerms,
		addTerm = addTerm,
		removeTerm = removeTerm,
		findTermsForQuery = findTermsForQuery,
		clearTerms = clearTerms
	}
end

return createRecentSearchTermsStorage
