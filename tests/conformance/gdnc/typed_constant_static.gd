# A static variable set through its class takes a value by its own type, as
# GDScript::_set() does: NAMES[key] is an Array typed PackedStringArray (see
# typed_constant_values.gd).
const NAMES: Dictionary[int, PackedStringArray] = { 1: ["apple", "pear", "plum"] }
const TEXTS: Dictionary[int, String] = { 1: [&"apple"][0] }
const LABELS: Dictionary[int, StringName] = { 1: ["pear"][0] }


class Holder:
	static var names: PackedStringArray
	static var text: String
	static var label: StringName
	static var count: int
	static var watched: PackedStringArray:
		set(value):
			print("setter ", type_string(typeof(value)), " ", value.size())
			watched = value


class Child extends Holder:
	pass


func show(value: Variant) -> void:
	print(type_string(typeof(value)), " ", value)


func test():
	var key := 1
	Holder.names = NAMES[key]
	show(Holder.names)
	print(Holder.names.size(), " ", Holder.names.find("pear", 0))
	Holder.text = TEXTS[key]
	show(Holder.text)
	print(Holder.text.length())
	Holder.label = LABELS[key]
	show(Holder.label)
	Holder.watched = NAMES[key]
	Child.names = PackedStringArray()
	Child.names = NAMES[key]
	show(Holder.names)

	# Values that hold their type.
	var names: PackedStringArray = ["fig"]
	Holder.names = names
	Holder.text = "plum"
	Holder.count = key
	show(Holder.names)
	show(Holder.text)
	show(Holder.count)
