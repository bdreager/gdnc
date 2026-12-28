# An engine method converts an argument by the type it holds, which for a value
# of a typed constant may not be the one it is declared with (see
# typed_constant_values.gd), where a default argument is left out, a parameter
# is a Variant, or an argument is an untyped local. (With every argument given
# and typed the interpreter goes by the declared types and misreads the value:
# not here.)
const NAMES: Dictionary[int, PackedStringArray] = { 1: ["apple", "pear", "plum"] }
const POINTS: Dictionary[int, PackedVector2Array] = { 1: [Vector2(0, 0), Vector2(30, 0), Vector2(30, 40)] }
const TEXTS: Dictionary[int, String] = { 1: [&"apple"][0] }
const LABELS: Dictionary[int, StringName] = { 1: ["pear"][0] }


class Tagged extends Node:
	func tag(key: int) -> void:
		add_to_group(LABELS[key])
		set_meta(LABELS[key], self)
		print(get_groups(), " ", has_meta(&"pear"))


func test():
	var key := 1

	# A default argument left out.
	var node := Node.new()
	node.add_to_group(LABELS[key])
	print(node.get_groups())
	print(ResourceLoader.exists(TEXTS[key]), " ", ClassDB.class_get_signal_list(LABELS[key]).size())
	print(Geometry2D.offset_polygon(POINTS[key], 1.0).size())
	var tagged := Tagged.new()
	tagged.tag(key)
	tagged.free()

	# A Variant parameter: the variable given keeps its value.
	var label: StringName = LABELS[key]
	node.set_meta(label, 5)
	print(node.get_meta_list(), " ", label, " ", type_string(typeof(label)))
	print(node.get_meta(LABELS[key], -1))
	var config := ConfigFile.new()
	config.set_value(TEXTS[key], "k", 3)
	print(config.get_sections(), " ", config.get_value(TEXTS[key], "k"))

	# A value given to the Variant parameter itself is not converted.
	node.set_meta(&"names", NAMES[key])
	print(type_string(typeof(node.get_meta(&"names"))))

	# An argument the source leaves untyped.
	var persistent = false
	node.add_to_group(LABELS[key], persistent)
	print(node.get_groups())

	# Values that hold their type.
	node.add_to_group(&"figs")
	node.set_meta(&"count", 2)
	print(node.get_groups(), " ", node.get_meta(&"count"))
	node.free()
