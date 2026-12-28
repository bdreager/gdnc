# ResourceLoader.exists() and load() with a type hint, for a script nothing
# has loaded yet: only a loader that takes the type may answer, so asked for
# as anything but a script it does not exist and does not load. Once it is
# loaded, itself or as a dependency of another script, the engine finds it in
# its cache and does not look at the type.
const HELPER = "res://gdnc/script_type_hint_helper.notest.gd"
const TYPES = ["", "Script", "GDScript", "script", "Resource", "PackedScene", "Texture2D", "NoSuchType"]
const PRELOADED = preload("res://gdnc/script_type_hint_preload.notest.gd")
const DEPENDENCIES = ["res://gdnc/script_type_hint_preload.notest.gd", "res://gdnc/script_type_hint_next.notest.gd",
		"res://gdnc/script_type_hint_named.notest.gd"]


func show_exists(path: String) -> void:
	for type: String in TYPES:
		print("exists as \"", type, "\": ", ResourceLoader.exists(path, type))


func load_threaded(type: String) -> Resource:
	print(ResourceLoader.load_threaded_request(HELPER, type))
	return ResourceLoader.load_threaded_get(HELPER)


# Never called: the type is what makes the script a dependency.
func named(value: ScriptTypeHintNamed) -> int:
	return value.value()


# Asked for before anything here has used them.
func dependencies() -> void:
	for path: String in DEPENDENCIES:
		print(path.get_file())
		show_exists(path)
		var script: Script = ResourceLoader.load(path, "Resource")
		print(script.new().value() if script != null else null)
	print(ResourceLoader.load(DEPENDENCIES[0], "Texture2D") == PRELOADED)


# An interpreted script, as a mod is, that preloads one of the game's: the
# analyser passes the type GDNC's loader gives the script as the hint.
func mod() -> void:
	var script := GDScript.new()
	script.source_code = """extends RefCounted
const SCRIPT = preload("res://gdnc/script_type_hint_mod.notest.gd")
func value() -> int:
	return SCRIPT.new().value()
"""
	print(script.reload())
	print(script.new().value() if script.can_instantiate() else null)


func test():
	dependencies()
	mod()

	show_exists(HELPER)
	for type: String in ["Resource", "PackedScene", "Texture2D"]:
		print("load as ", type, ": ", ResourceLoader.load(HELPER, type))
	print("load threaded: ", load_threaded("Texture2D"))
	print(ResourceLoader.has_cached(HELPER))

	var script: Script = ResourceLoader.load(HELPER, "GDScript")
	print(script.new().value())
	show_exists(HELPER)
	print(ResourceLoader.load(HELPER, "Texture2D") == script)
	print(ResourceLoader.load(HELPER, "Script") == script)
