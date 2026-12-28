# An engine class as a value where the project makes every GDScript warning
# an error, an untyped declaration too. Compiled code takes the class from a
# script it writes at run time, which must pass them all.
func test():
	for property in ProjectSettings.get_property_list():
		if property.name.begins_with("debug/gdscript/warnings/") and property.type == TYPE_INT:
			ProjectSettings.set_setting(property.name, 2)
	# The parser reads the settings again on this signal, which the engine
	# emits only at the end of the frame.
	ProjectSettings.settings_changed.emit()
	var parser = JSON
	print(parser != null)
	print(parser.stringify([1, 2]))
	var classes := { "timer": Timer, "tween": Tween }
	print(classes.timer != null, " ", classes.tween != null)
	print("done")
