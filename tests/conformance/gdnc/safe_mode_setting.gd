# Safe mode, turned on by the project setting `gdnc/safe_mode`: on this
# machine tools/conformance.py runs the compiled test in a game whose
# override.cfg sets it, and checks that the game reports the mode and every
# native path off. Nothing else changes: each value below takes a path that
# is native otherwise, and prints what the interpreter prints.
signal fired(value)

class Tracked:
	var label := ""

	func _init(p_label: String) -> void:
		label = p_label

	func _notification(what: int) -> void:
		if what == NOTIFICATION_PREDELETE:
			print("freed ", label)


var total := 0


func add(p_value: int) -> void:
	total += p_value


# A String written into a variable that holds another type, an Array from
# range(), and values built in a variable.
func built_values() -> void:
	var left := "safe"
	var held: Variant = 42
	held = left + " mode"
	print(held, " ", typeof(held))
	held = range(3)
	print(held, " ", range(5, 1, -2), " ", range(0))
	held = StringName(left)
	print(held, " ", typeof(held))
	held = NodePath(left + "/path")
	print(held, " ", typeof(held))
	held = char(233) + String(&"name")
	print(held, " ", held.length(), " ", ord("x"))


# A Signal and a Callable of `self`, into variables holding other types.
func signals_and_callables() -> void:
	var held: Variant = "text"
	held = fired
	held.connect(add)
	held = add
	held.call(1)
	fired.emit(2)
	print(total, " ", fired.is_connected(add))
	fired.disconnect(add)


func strings() -> void:
	var word := "h\u00e9llo"
	var letters := []
	for letter in word:
		letters.append(letter)
	word[0] = "j"
	print(letters, " ", word, " ", word == "j\u00e9llo", " ", "llo" in word, " ", &"name" == "name")


func containers() -> void:
	var numbers := [1, 2.5, "three", &"four", null]
	numbers[1] = numbers[0]
	var shared := numbers
	shared[4] = [numbers.size()]
	print(numbers, " ", numbers == shared, " ", "three" in numbers)
	var typed: Array[int] = [3, 1, 2]
	typed[0] += 4
	print(typed, " ", typed.has(7))
	var named := { "a": 1, &"b": 2, 3: "c" }
	named["a"] += 1
	named[&"b"] = named.get("missing", [])
	for key in named:
		print(key, " ", named[key])
	print(named.has(3), " ", named.size(), " ", named.get(4, "none"))


func packed_arrays() -> void:
	var floats := PackedFloat64Array([1.5, 2.5])
	var copy := floats
	copy[0] = 4.0
	floats.append(3.5)
	var sum := 0.0
	for i in floats.size():
		sum += floats[i]
	print(floats, " ", copy, " ", sum, " ", 2.5 in copy, " ", floats == copy)
	var words := PackedStringArray(["x", "y"])
	words[1] = words[0] + "z"
	for word in words:
		print(word)


func transforms() -> void:
	var turned: Variant = Transform2D(0.0, Vector2(1, 2))
	turned = Transform2D(0.0, Vector2(3, 4))
	var box: Variant = AABB(Vector3.ZERO, Vector3.ONE)
	box.size = Vector3(1, 2, 3)
	print(turned.origin, " ", box.size)


# Reference counts, which decide when an object is freed.
func objects() -> void:
	var first := Tracked.new("first")
	var holders: Array = [first, first]
	first = Tracked.new("second")
	print(holders[0].label, " ", holders[0] == holders[1])
	holders.clear()
	print("cleared")
	var node := Node.new()
	var held: Variant = node
	node.free()
	print(is_instance_valid(held), " ", first.label)


func test():
	built_values()
	signals_and_callables()
	strings()
	containers()
	packed_arrays()
	transforms()
	objects()
	print("done")
