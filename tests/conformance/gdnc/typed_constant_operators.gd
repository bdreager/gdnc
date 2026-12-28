# An operator or a constructor beside an untyped local goes by the types its
# operands hold, which for a value of a typed constant may not be the one it is
# declared with (see typed_constant_values.gd). The compiler types such a
# local, and must not go by the other operand's declared type for it. (With
# both typed in the source the interpreter does: not here.)
const POINTS: Dictionary[int, PackedVector2Array] = { 1: [Vector2(0, 0), Vector2(30, 0), Vector2(30, 40)] }
const NUMBERS: Dictionary[int, PackedInt64Array] = { 1: [10, 20, 30] }
const TEXTS: Dictionary[int, String] = { 1: [&"count %d"][0] }
const COLORS: Dictionary[int, String] = { 1: [&"red"][0] }


func test():
	var key := 1
	var number = 20
	var point = Vector2(30, 40)
	print(number in NUMBERS[key], " ", number + 1 in NUMBERS[key])
	print(point in POINTS[key], " ", not (point in POINTS[key]))
	print(TEXTS[key] % number)
	var alpha = 0.5
	print(Color(COLORS[key], alpha))

	# Values that hold their type.
	var numbers: PackedInt64Array = [1, 20]
	var name := "blue"
	print(number in numbers, " ", Color(name, alpha), " ", "%d" % number)
