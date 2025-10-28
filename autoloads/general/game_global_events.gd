## This is where all the main and common signals are located, otherwise referred to as a SignalBus
extends Node

#region Setup
func _ready() -> void:
	Dialogic.timeline_started.connect(_on_timeline_started)
	Dialogic.timeline_ended.connect(_on_timeline_ended)
#endregion

#region Signal Callbacks
func _on_timeline_started() -> void:
	GameGlobal.paused = true

func _on_timeline_ended() -> void:
	GameGlobal.paused = false
#endregion
