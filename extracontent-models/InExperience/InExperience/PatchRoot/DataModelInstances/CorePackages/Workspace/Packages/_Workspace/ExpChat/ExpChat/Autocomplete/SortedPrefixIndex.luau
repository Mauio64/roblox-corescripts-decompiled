local SortedPrefixIndex = {}
SortedPrefixIndex.__index = SortedPrefixIndex

function SortedPrefixIndex.new()
	return (setmetatable({ keys = {}, isSorted = false }, SortedPrefixIndex))
end

function SortedPrefixIndex:insert(p: string)
	table.insert(self.keys, p)
	self.isSorted = false
end

function SortedPrefixIndex:setKeys(keys)
	self.keys = keys
	self.isSorted = false
end

function SortedPrefixIndex:finalize()
	if self.isSorted then
		return
	end

	table.sort(self.keys)
	local v = nil
	local count = 0

	for _, key in self.keys do
		if key == v then
			continue
		end

		count += 1
		self.keys[count] = key
		v = key
	end

	for i = count + 1, #self.keys do
		self.keys[i] = nil
	end

	self.isSorted = true
end

local function findFirstAtOrAfter(keys, list: string)
	local v = #keys + 1
	local firstAtOrAfter = 1

	while firstAtOrAfter < v do
		local v2 = math.floor((firstAtOrAfter + v) / 2)

		if keys[v2] < list then
			firstAtOrAfter = v2 + 1
		else
			v = v2
		end
	end

	return firstAtOrAfter
end

function SortedPrefixIndex:autocomplete(list: string)
	self:finalize()
	local result = {}

	for i = findFirstAtOrAfter(self.keys, list), #self.keys do
		local key = self.keys[i]

		if string.sub(key, 1, #list) ~= list then
			break
		end

		table.insert(result, key)
	end

	return result
end

return SortedPrefixIndex
