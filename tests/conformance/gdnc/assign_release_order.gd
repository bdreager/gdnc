# `target = source` where the old value's release runs code that changes
# `source` (a Piece's predelete). The interpreter copies a variable where it
# is: with a value of the target's type the new one is read first, with one
# of another type the old one is released first, so what the predelete left
# in `source` is what arrives (Variant::operator=()). A value read from
# another object is fetched before anything is released, as it may be the old
# value's own. A copy that only the engine can count (a Callable, an object
# of an interpreted script) follows both rules.
class Piece:
	var on_free: Callable
	var next: Variant

	func _init(p_on_free := Callable()) -> void:
		on_free = p_on_free

	func _notification(what: int) -> void:
		if what == NOTIFICATION_PREDELETE and on_free.is_valid():
			on_free.call()

	func count() -> int:
		return 1


class Holder:
	var held: Variant


signal fired

var source: Variant
var held: Variant
var number := 1
var ratio := 0.5
var flag := false
var place := Vector2(1, 1)
var turned := Transform2D(0.0, Vector2(1, 1))
var next_piece: Piece
static var shared: Variant


func clear_source() -> void:
	source = null


func change_all() -> void:
	source = "changed"
	number = 2
	ratio = 1.5
	flag = true
	place = Vector2(2, 2)
	turned = Transform2D(0.0, Vector2(2, 2))
	next_piece = Piece.new()


func reset() -> void:
	number = 1
	ratio = 0.5
	flag = false
	place = Vector2(1, 1)
	turned = Transform2D(0.0, Vector2(1, 1))
	next_piece = null


# An object of an interpreted script, held once: only the engine can count it.
func foreign() -> RefCounted:
	var script := GDScript.new()
	script.source_code = "extends RefCounted\n"
	script.reload()
	return script.new()


func values() -> Array:
	return [clear_source, fired, Transform2D(), Basis(), foreign(), Piece.new(), "text", &"name", ^"a/b", [1], { "a": 1 },
			PackedInt32Array([1]), Vector2(1, 2), 5, 2.5, true]


# Into a local, a member, a static variable and another object's member,
# over an Array and over an object.
func other_types() -> void:
	var line := []
	for value: Variant in values():
		source = value
		var local: Variant = [Piece.new(clear_source)]
		local = source
		line.append(typeof(local))
		source = value
		local = Piece.new(clear_source)
		local = source
		line.append(typeof(local))
		source = value
		held = [Piece.new(clear_source)]
		held = source
		line.append(typeof(held))
		source = value
		shared = [Piece.new(clear_source)]
		shared = source
		line.append(typeof(shared))
		source = value
		var holder := Holder.new()
		holder.held = [Piece.new(clear_source)]
		holder.held = source
		line.append(typeof(holder.held))
	print(line)


# Null, and members of a plain type, which compiled code holds as such.
func plain_members() -> void:
	source = null
	var local: Variant = [Piece.new(change_all)]
	local = source
	print(local)
	reset()
	local = [Piece.new(change_all)]
	local = number
	print(local)
	reset()
	local = [Piece.new(change_all)]
	local = ratio
	print(local)
	reset()
	local = [Piece.new(change_all)]
	local = flag
	print(local)
	reset()
	local = [Piece.new(change_all)]
	local = place
	print(local)
	reset()
	local = [Piece.new(change_all)]
	local = turned
	print(local)
	reset()
	var typed := Piece.new(change_all)
	typed = next_piece
	print(typed == null)
	reset()
	source = null
	typed = Piece.new(func() -> void: source = Piece.new())
	typed = source
	print(typed == null)


# The same type: the new value is read first.
func same_type() -> void:
	source = [1]
	var local: Variant = [Piece.new(clear_source)]
	local = source
	print(local)
	source = foreign()
	local = Piece.new(clear_source)
	local = source
	print(typeof(local))


# The old value holds the only reference to the new one.
func owned() -> void:
	for value: Variant in values():
		var local: Variant = Piece.new()
		local.next = value
		local = local.next
		var typed := Piece.new()
		typed.next = value
		held = typed
		typed = null
		held = held.next
		print(typeof(local), " ", typeof(held))


func test():
	other_types()
	plain_members()
	same_type()
	owned()
