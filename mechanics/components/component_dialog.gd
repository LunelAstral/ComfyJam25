## A component that holds dialogic timelines and variables.
class_name DialogComponent extends Node

# TODO: Might wanna come back to set up multiple timeline handling

#region Declarations
@export var dialog : DialogicTimeline
#endregion

#region Handlers
func run_dialog() -> void:
	if not dialog:
		return
	
	Dialogic.start_timeline(dialog)
#endregion
