@tool
extends EditorPlugin

const GeminiAssistDock = preload("res://addons/gemini_assist/gemini_assist_dock.gd")

var _dock: Control


func _enter_tree() -> void:
	_dock = GeminiAssistDock.new()
	_dock.name = "GeminiAssist"
	add_control_to_dock(DOCK_SLOT_RIGHT_UL, _dock)


func _exit_tree() -> void:
	if is_instance_valid(_dock):
		remove_control_from_docks(_dock)
		_dock.queue_free()
	_dock = null
