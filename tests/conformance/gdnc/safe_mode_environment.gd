# The environment's GDNC_SAFE_MODE over the project setting: on this machine
# tools/conformance.py runs the compiled test with GDNC_SAFE_MODE=0 in a game
# whose override.cfg turns `gdnc/safe_mode` on, and checks that the game
# reports safe mode off, from the environment, and every native path on. The
# output is the interpreter's in either mode.
class Counter:
	var count := 0

	func add(p_value: int) -> int:
		count += p_value
		return count


func test():
	var counter := Counter.new()
	var values: Array = [counter, "text", [1, 2], { "key": &"name" }]
	for i in 3:
		values[0].add(i)
	values[1] += "!"
	values[2][0] = values[3]["key"]
	print(counter.count, " ", values[1], " ", values[2], " ", values[3])
