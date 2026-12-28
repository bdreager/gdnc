# A variable that takes an object while it holds the last reference to
# another: the new object is referenced before the old one is released, whose
# predelete may change where the new one was read from. So too where only the
# engine can count the new one: an object held once that has a binding
# (inst_to_dict() makes one), whose copy goes through
# gdnc::assign_other()'s last lines.
class Def:
	var x := 3


class Holder:
	var def: Def


class Piece:
	var on_free: Callable

	func _notification(what):
		if what == NOTIFICATION_PREDELETE and on_free.is_valid():
			on_free.call()

	func count() -> int:
		return 1


func make_piece(on_free: Callable) -> Piece:
	var piece := Piece.new()
	piece.on_free = on_free
	return piece


func read_member(holder: Holder) -> int:
	var total := make_piece(func(): holder.def = null).count() + holder.def.x
	return total


func test():
	var holder := Holder.new()
	holder.def = Def.new()
	print(inst_to_dict(holder.def).size())
	print(read_member(holder))
	print(holder.def)
