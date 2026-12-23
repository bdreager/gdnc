# A value read from a typed constant may not have the type it is declared
# with: the analyser converts neither an array literal nor a subscript inside
# the constant, so NAMES[key] is an Array typed PackedStringArray, and
# TEXTS[key] a StringName typed String. The interpreter converts one where it
# checks a value's own type. Here: passed to a script's function, or set on
# another object or in an engine property. The typed_constant_* tests beside
# this one have the calls, indexes and operators that go by a value's own type.
# (A loop over NAMES[key] itself, or a call with every argument given and typed
# and no Variant parameter, is in none of them: the interpreter goes by the
# declared type there and reads the Array as a packed array.)
const NAMES: Dictionary[int, PackedStringArray] = { 1: ["apple", "pear", "plum"] }
const POINTS: Dictionary[int, PackedVector2Array] = { 1: [Vector2(1, 2), Vector2(3, 4), Vector2(5, 6)] }
const TEXTS: Dictionary[int, String] = { 1: [&"apple"][0] }
const LABELS: Dictionary[int, StringName] = { 1: ["pear"][0] }
const FIGS: PackedStringArray = ["fig"]
const CONVERTED: Dictionary[int, PackedStringArray] = { 1: FIGS }


class Report:
	static func show(what: String, names: PackedStringArray) -> void:
		print(what, ": ", type_string(typeof(names)), " ", names.size())
		for name: String in names:
			print("  ", name)


class Holder:
	var names: PackedStringArray
	var text: String
	var checked: PackedStringArray:
		set(value):
			Report.show("setter", value)
			checked = value


class Base:
	func _init(names: PackedStringArray) -> void:
		Report.show("base _init", names)

	func over(names: PackedStringArray) -> void:
		Report.show("base", names)


class Derived extends Base:
	func _init(key: int) -> void:
		super(NAMES[key])

	func over(names: PackedStringArray) -> void:
		Report.show("derived", names)
		super(NAMES[1])


class Shape extends Polygon2D:
	func fill(key: int) -> void:
		polygon = POINTS[key]
		name = TEXTS[key]


func text(value: String) -> void:
	print(type_string(typeof(value)), " ", value, " ", value.length())


func label(value: StringName) -> void:
	print(type_string(typeof(value)), " ", value)


func optional(names: PackedStringArray, times := 1) -> void:
	Report.show("optional %d" % times, names)


func overwritten(names: PackedStringArray, key: int) -> void:
	Report.show("parameter", names)
	names = NAMES[key]
	Report.show("parameter set again", names)


func resumed(names: PackedStringArray) -> void:
	await Engine.get_main_loop().process_frame
	Report.show("coroutine", names)


func test():
	var key := 1
	print(NAMES, " ", type_string(typeof(NAMES[key])))
	Report.show("constant", NAMES[key])
	Report.show("converted constant", CONVERTED[key])
	var local: PackedStringArray = NAMES[key]
	Report.show("variable", local)
	text(TEXTS[key])
	label(LABELS[key])
	optional(NAMES[key])
	optional(NAMES[key], 2)
	overwritten(NAMES[key], key)
	Derived.new(key).over(NAMES[key])
	var base: Base = Derived.new(key)
	base.over(NAMES[key])
	var untyped: Variant = self
	untyped.optional(NAMES[key], 3)
	await resumed(NAMES[key])

	var holder := Holder.new()
	holder.names = NAMES[key]
	Report.show("member", holder.names)
	holder.text = TEXTS[key]
	text(holder.text)
	holder.checked = NAMES[key]

	var shape := Shape.new()
	shape.fill(key)
	print(shape.name, " ", shape.polygon)
	shape.polygon = PackedVector2Array()
	shape.polygon = POINTS[key]
	shape.name = LABELS[key]
	print(shape.name, " ", shape.polygon)
	shape.free()
