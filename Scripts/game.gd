extends Node2D

const PLAYER = preload("res://Scenes/player.tscn")

var keymap

#var save_vars = {
	#"highscore":2,
	#"games_played":3
#}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$HUD.hide()
	$Settings.hide()
	$Splash.show()
	#load_keymap()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
		

func _on_splash_screen_timeover() -> void:
	$Splash.hide()
	$HUD.show()
	$Settings.show()
	
	# Create the player and import it into the scene
	var player = PLAYER.instantiate()
	add_child(player)
	player.set_player_position(Vector2(100, 100))
	
	# Connect the health changed signal to the hud function to update the display
	player.player_health_changed.connect(player_health_changed)
	
	# Display initial health of the player
	player.player_health_changed.emit(player.health)
	
	# Connect the coin collected signal to the hud function to update the display
	player.coin_collected.connect(coin_collected)
	
	# Display initial number of coins of the player
	player.coin_collected.emit(player.coins)
	


func load_keymap():
	var json = JSON.new()
	var keymapfile = FileAccess.open("user://keymap.dat", FileAccess.READ)
	var error = json.parse(keymapfile.get_line())
	
	if error == OK:
		keymap = json.data
		
	#print(keymap)

func player_health_changed(new_health: int):
	$HUD.update_health(new_health)

func coin_collected(amount: int):
	$HUD.update_coins(amount)


#func save_to_file():
	#var file = FileAccess.open("user://keymap.dat", FileAccess.WRITE)
	#file.store_line(JSON.stringify(save_vars))
