extends Control

signal splash_screen_timeover

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_splash_countdown_timeout() -> void:
	splash_screen_timeover.emit()
