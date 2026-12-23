# ResourceLoader.exists() and load() with a type hint, for a script nothing
# has loaded yet: only a loader that takes the type may answer, so asked for
# as anything but a script it does not exist and does not load. Once it is
# loaded, the engine finds it in its cache and does not look at the type.
const HELPER = "res://gdnc/script_type_hint_helper.notest.gd"
const TYPES = ["", "Script", "GDScript", "script", "Resource", "PackedScene", "Texture2D", "NoSuchType"]


func show_exists() -> void:
	for type: String in TYPES:
		print("exists as \"", type, "\": ", ResourceLoader.exists(HELPER, type))


func load_threaded(type: String) -> Resource:
	print(ResourceLoader.load_threaded_request(HELPER, type))
	return ResourceLoader.load_threaded_get(HELPER)


func test():
	show_exists()
	for type: String in ["Resource", "PackedScene", "Texture2D"]:
		print("load as ", type, ": ", ResourceLoader.load(HELPER, type))
	print("load threaded: ", load_threaded("Texture2D"))
	print(ResourceLoader.has_cached(HELPER))

	var script: Script = ResourceLoader.load(HELPER, "GDScript")
	print(script.new().value())
	show_exists()
	print(ResourceLoader.load(HELPER, "Texture2D") == script)
	print(ResourceLoader.load(HELPER, "Script") == script)
