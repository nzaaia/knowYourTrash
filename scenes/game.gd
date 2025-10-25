extends Node2D
signal trash_spawned
# Called when the node enters the scene tree for the first time.
var notbin

func _ready() -> void:
	%loop.play()
	%Gameover.visible = false
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if TrashInfo.over_lapped_bodies >8:
		get_tree().paused = true
	var score = str(TrashInfo.score)
	%Score_display.text = score	
	
	#var time = str(floor(%gametimer.time_left))
	#%Time.text = 'Time remaining : '+ time	

	notbin = get_node("/root/Game/above_bin").get_overlapping_bodies()

		
	
func spawn_trash(path):
	
	#creating instance of my trash
	const trash_path= "res://trashhh.tscn"
	var mytrash = preload(trash_path).instantiate()
	
	#assigning a spawn position
	mytrash.position = path.position
	
	#importing dict with all the info
	var all_trash = TrashInfo.info
	var random_trash = all_trash.pick_random()
	
	#assigning all the properties
	mytrash.get_node("Sprite2D").texture = random_trash.texture
	mytrash.type= random_trash.type
	if  mytrash.get_node("Sprite2D").texture:
		var size = mytrash.get_node("Sprite2D").texture.get_size() / 2  
		var collision_shape = mytrash.get_node("CollisionShape2D")
		var area_collision_shape = mytrash.get_node("Area2D/CollisionShape2D")
		collision_shape.shape = RectangleShape2D.new()  # Create a new shape to avoid overwriting existing ones
		collision_shape.shape.extents = size/3 
		
		if mytrash.name == "bottle" or "used tea bag":
			area_collision_shape.shape = RectangleShape2D.new()
			area_collision_shape.shape.extents = size*1.25
		else:
			area_collision_shape.shape = RectangleShape2D.new()
			area_collision_shape.shape.extents = size
	#mytrash.get_child(2).get_node("CollisionShape2D").shape.set_deferred("extents", Vector2(x/2,y/2))
	add_child(mytrash)
	trash_spawned.emit()
	

func _on_timer_timeout() -> void:
	spawn_trash(%Path1)

func _on_timer_2_timeout() -> void:
	spawn_trash(%Path2)
	%Timer2.start(8)	

func _on_timer_3_timeout() -> void:
	spawn_trash(%Path3)
	%Timer3.start(8)


func _on_game_timer_timeout() -> void:
	get_tree().paused = true


#func _on_bluebin_gameover() -> void:
	#%Time.text = 'Time remaining : '+ '0'


func _on_remaining_timeout() -> void:
	if TrashInfo.gametime>0:
		TrashInfo.gametime-=1
		%Time.text = str(TrashInfo.gametime) 
	else:
		%Time.text = '0'
		get_tree().paused= true
		%Gameover.visible = true
		
		
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menul.tscn")
