# An untyped local as the index makes the interpreter look the element up by
# the type the base holds, which for a value of a typed constant may not be the
# one it is declared with (see typed_constant_values.gd): NAMES[key] is an Array
# typed PackedStringArray. The compiler finds that the local is always an int,
# and must not read the Array as a packed array for it. (With an index declared
# int the interpreter does: not here.)
const NAMES: Dictionary[int, PackedStringArray] = { 1: ["apple", "pear", "plum"] }
const POINTS: Dictionary[int, PackedVector2Array] = { 1: [Vector2(0, 0), Vector2(30, 0), Vector2(30, 40)] }
const NUMBERS: Dictionary[int, PackedInt64Array] = { 1: [10, 20, 30] }
const SHARES: Dictionary[int, PackedFloat32Array] = { 1: [0.25, 0.5, 0.75] }
const FIGS: PackedStringArray = ["fig", "date"]
const LISTS: Dictionary[int, Array] = { 1: [FIGS][0] }

var numbers: PackedInt64Array


func sum(values: PackedInt64Array) -> int:
	var total = 0
	var i = 0
	while i < 3:
		total += values[i]
		i += 1
	return total


func test():
	var key := 1
	var u = 1
	print(NAMES[key][u], " ", POINTS[key][u], " ", NUMBERS[key][u], " ", SHARES[key][u], " ", LISTS[key][u])
	var name: String = NAMES[key][u]
	var point: Vector2 = POINTS[key][u]
	var number: int = NUMBERS[key][u]
	print(name, " ", point, " ", number)

	# Held in a local and in a member.
	var local: PackedInt64Array = NUMBERS[key]
	numbers = NUMBERS[key]
	print(local[u], " ", numbers[u], " ", type_string(typeof(local)))
	var total = 0
	for i in 3:
		var at = i
		total += local[at] + numbers[at]
	print(total, " ", sum(NUMBERS[key]))

	# Set: a copy of the Array, still typed as a packed array.
	var copy: PackedInt64Array = NUMBERS[key].slice(0)
	copy[u] = 21
	var value = 11
	copy[0] = value
	print(copy, " ", type_string(typeof(copy)))
	for i in 3:
		var at = i
		copy[at] = i
	print(copy)

	# Values that hold their type.
	var plain: PackedInt64Array = [1, 2, 3]
	plain[u] = 5
	print(plain[u], " ", plain, " ", FIGS[u], " ", sum(plain))
