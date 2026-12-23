# A builtin type's method called by name goes by the type its base and its
# arguments hold, which for a value of a typed constant may not be the one
# they are declared with (see typed_constant_values.gd). The interpreter calls
# by name where a default argument is left out, a parameter is a Variant, or an
# argument is an untyped local. (With every argument given and typed it goes by
# the declared types and misreads the value: not here.)
const NAMES: Dictionary[int, PackedStringArray] = { 1: ["apple", "pear", "plum"] }
const POINTS: Dictionary[int, PackedVector2Array] = { 1: [Vector2(0, 0), Vector2(30, 0), Vector2(30, 40)] }
const TEXTS: Dictionary[int, String] = { 1: [&"apple"][0] }
const COLORS: Dictionary[int, String] = { 1: [&"red"][0] }
const FIGS: PackedStringArray = ["fig", "date"]
const LISTS: Dictionary[int, Array] = { 1: [FIGS][0] }

var names: PackedStringArray


func returned(key: int) -> PackedStringArray:
	return NAMES[key]


func show(value: Variant) -> void:
	print(type_string(typeof(value)), " ", value)


func test():
	var key := 1

	# A default argument left out: the base's type, then an argument's.
	print(NAMES[key].find("pear"))
	show(POINTS[key].slice(1))
	print(TEXTS[key].split("p"))
	print("an apple".find(TEXTS[key]))
	print("one apple two".split(TEXTS[key]))
	print("one apple two".rsplit(TEXTS[key], true))
	print(returned(key).find("plum"))
	names = NAMES[key]
	print(names.find("plum"), " ", type_string(typeof(names)))
	var chosen: PackedStringArray = NAMES[key] if key == 1 else FIGS
	print(chosen.find("plum"), " ", chosen.find("kiwi"))

	# A Variant parameter.
	print(LISTS[key].has("fig"), " ", LISTS[key].find("date"))
	show(LISTS[key].slice(1))
	var list: Array = LISTS[key]
	print(list.has("fig"), " ", list.count("date"), " ", type_string(typeof(list)))

	# An argument the source leaves untyped.
	var from = 1
	print(NAMES[key].find("pear", from), " ", NAMES[key].get(from))
	print("an apple".find(TEXTS[key], from))

	# A static method: a default left out is by name too.
	var fallback = Color.BLACK
	print(Color.from_string(COLORS[key], fallback))

	# Values that hold their type.
	var plain: PackedStringArray = ["fig", "date"]
	print(plain.find("date"), " ", plain.slice(1), " ", "a,b".split(","))
	var entries: Array = [1, 2]
	entries.append(3)
	print(entries, " ", entries.has(3))
