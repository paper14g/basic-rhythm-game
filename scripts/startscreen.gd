extends CanvasLayer

@onready var conductor =$"../Conductor"
var savepos := 0.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = true
	get_tree().paused = true


func _on_button_pressed() -> void:
	set_paused(false)
	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		set_paused(!get_tree().paused)
func set_paused(is_paused: bool) -> void:
	visible = is_paused
	get_tree().paused = is_paused
	if is_paused:
		savepos = conductor.get_playback_position()
		conductor.stop()
	else:
		conductor.play(savepos)
		
