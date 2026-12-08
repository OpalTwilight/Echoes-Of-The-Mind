extends Control



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_health(new_health: int):
	$Health.text = str(new_health)

func update_coins(amount: int):
	$Coins.text = str(amount)
