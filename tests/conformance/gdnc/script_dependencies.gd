# What the engine answers about a script whose file is an empty `x.gdc`, named
# by an `x.gd.remap`, as an export that compiles leaves it: exists() is true,
# get_dependencies() is empty, and neither prints an error, because GDScript's
# loader, which is asked too, takes an empty file. It covers that engine
# behaviour on each target. It does not cover GDNC's export or loader, and
# passes whatever they do: this suite's games hold the sources, so the test
# writes the pair itself, and GDScript's loader answers for GDNC's.
# check_excluded_scripts() in tools/phase3_check.py covers those two.
const HELPER = "res://gdnc/script_dependencies_helper.notest"


func show(path: String) -> void:
	print(ResourceLoader.exists(path), " ", ResourceLoader.get_dependencies(path))


func test():
	show(get_script().resource_path)
	show(HELPER + ".gd")

	var pack := OS.get_temp_dir().path_join("gdnc-script-dependencies-%d.pck" % OS.get_process_id())
	var packer := PCKPacker.new()
	print(packer.pck_start(pack))
	print(packer.add_file_from_buffer(HELPER + ".gdc", PackedByteArray()))
	print(packer.add_file_from_buffer(HELPER + ".gd.remap", ("[remap]\n\npath=\"%s.gdc\"\n" % HELPER).to_utf8_buffer()))
	print(packer.flush())
	print(ProjectSettings.load_resource_pack(pack))
	print(FileAccess.file_exists(HELPER + ".gdc"))
	show(HELPER + ".gd")
	DirAccess.remove_absolute(pack)
