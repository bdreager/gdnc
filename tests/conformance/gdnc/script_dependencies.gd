# ResourceLoader.get_dependencies() asks every loader that takes the path, so
# GDScript's opens a compiled script's file too. An export that compiles leaves
# an empty `x.gdc` and an `x.gd.remap` naming it; this suite's games hold the
# sources instead, so a pack puts such a pair over the helper's here.
# tools/phase3_check.py runs what an export really leaves.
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
