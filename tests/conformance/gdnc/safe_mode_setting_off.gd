# Safe mode, on by default, turned off by the project setting
# `gdnc/safe_mode`: on this machine tools/conformance.py runs the compiled test
# in a game whose override.cfg sets it to false, and checks that the game
# reports safe mode off, from the project setting, and every native path on.
func test():
	var words := PackedStringArray(["a", "b"])
	words[1] = words[0] + "c"
	var held: Array = [words, "text", { "key": &"name" }]
	held[1] = held[2]["key"]
	print(held, " ", held[0].size())
