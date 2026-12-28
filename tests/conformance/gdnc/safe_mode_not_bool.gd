# The project setting `gdnc/safe_mode` set to a String, "false", which would
# convert to true: on this machine tools/conformance.py runs the compiled test
# in a game whose override.cfg sets it so, and checks that the game ignores it
# and reports the default mode, safe mode on, and every native path off.
func test():
	var numbers := [1, 2, 3]
	numbers[0] = numbers.size()
	print(numbers)
