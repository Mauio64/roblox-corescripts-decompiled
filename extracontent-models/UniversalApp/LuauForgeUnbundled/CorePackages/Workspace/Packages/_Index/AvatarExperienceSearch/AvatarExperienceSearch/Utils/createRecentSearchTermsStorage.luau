local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local safeAppStorageService = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceCommon").Lib.SafeAppStorageService
local getLocalUserId = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/getLocalUserId")
local getAutocompleteQueryKey = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/getAutocompleteQueryKey")
local MarketplaceQueryNormalizer = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Utils/MarketplaceQueryNormalizer")

local GetFIntAXMaxRecentSearchTerms = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Flags/GetFIntAXMaxRecentSearchTerms")

local function getUserId()
	return getLocalUserId(Players) or "defaultUserId"
end

local function createRecentSearchTermsStorage(p2, p3)
	local v5 = if p3 then p3.useMemoryStorage == true else false

	local function getTerms()
		local v6 = getLocalUserId(Players) or "defaultUserId"

		local item = safeAppStorageService.getItem(p2, v5)
		local v7 = (not item or item == "") and "{}" or item
		local terms = {}
		local success, result = pcall(function()
			local jsonDecode = HttpService:JSONDecode(v7)

			if jsonDecode.userId == v6 then
				terms = jsonDecode.terms or {}
			end
		end)

		if success == false then
			warn(`createRecentSearchTermsStorage({p2}) getTerms JSONDecode error: {result}`)
		end

		return terms
	end

	local function getTermsWithout(p4)
		local terms = getTerms()
		local v6 = getAutocompleteQueryKey(p4)

		if v6 == nil then
			return terms
		end

		for k, term in terms do
			if getAutocompleteQueryKey(term) == v6 then
				table.remove(terms, k)
				return terms
			end
		end

		return terms
	end

	local function saveTerms(p4)
		local v6 = getLocalUserId(Players) or "defaultUserId"

		local success, result = pcall(function()
			local jsonEncode = HttpService:JSONEncode({ userId = v6, terms = p4 })
			safeAppStorageService.setItem(p2, jsonEncode, v5)
			safeAppStorageService.flush()
		end)

		if success == false then
			warn(`createRecentSearchTermsStorage({p2}) saveTerms JSONEncode error: {result}`)
		end
	end

	local function addTerm(p4)
		if p4 == nil or p4 == "" then
			return getTerms()
		end

		local queryWhitespace = MarketplaceQueryNormalizer.normalizeQueryWhitespace(p4)

		if queryWhitespace == nil or getAutocompleteQueryKey(queryWhitespace) == nil then
			return getTerms()
		end

		local termsWithout = getTermsWithout(queryWhitespace)
		table.insert(termsWithout, 1, queryWhitespace)

		if #termsWithout > GetFIntAXMaxRecentSearchTerms() then
			table.remove(termsWithout)
		end

		local v6 = getLocalUserId(Players) or "defaultUserId"

		local success, result = pcall(function()
			local jsonEncode = HttpService:JSONEncode({
				userId = v6,
				terms = termsWithout
			})
			safeAppStorageService.setItem(p2, jsonEncode, v5)
			safeAppStorageService.flush()
		end)

		if success == false then
			warn(`createRecentSearchTermsStorage({p2}) saveTerms JSONEncode error: {result}`)
		end

		return termsWithout
	end

	local function removeTerm(p4)
		if p4 == nil or p4 == "" then
			return getTerms()
		end

		local termsWithout = getTermsWithout(p4)
		local v6 = getLocalUserId(Players) or "defaultUserId"

		local success, result = pcall(function()
			local jsonEncode = HttpService:JSONEncode({
				userId = v6,
				terms = termsWithout
			})
			safeAppStorageService.setItem(p2, jsonEncode, v5)
			safeAppStorageService.flush()
		end)

		if success == false then
			warn(`createRecentSearchTermsStorage({p2}) saveTerms JSONEncode error: {result}`)
		end

		return termsWithout
	end

	local function findTermsForQuery(p4)
		local terms = getTerms()

		if p4 == nil or p4 == "" then
			return terms
		end

		local v6 = getAutocompleteQueryKey(p4)

		if v6 == nil then
			return terms
		end

		local terms2 = {}

		for k, term in terms do
			local v7 = getAutocompleteQueryKey(term)

			if v7 and string.sub(v7, 1, #v6) == v6 then
				table.insert(terms2, term)
			end
		end

		return terms2
	end

	local function clearTerms()
		safeAppStorageService.setItem(p2, "{}", v5)
		safeAppStorageService.flush()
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
