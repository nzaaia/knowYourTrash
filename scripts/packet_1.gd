extends RigidBody2D
signal clickselected
var mouse_is_onit = false

func _ready() -> void:
	pass # Replace with function body.
	
func _on_mouse_entered() -> void:
	input_pickable= true
	mouse_is_onit= true
	
func _on_mouse_exited() -> void:
	input_pickable = true
	mouse_is_onit = false
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#var direction = Vector2.RIGHT
	#position+= direction*delta
	#get_colliding_bodies()


#func _on_body_exited(body: Node) -> void:
	#freeze= true
func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if mouse_is_onit==true:
		print('yes clicked')
		if event.is_action_pressed("mouse clicked"):
			print('Moouse clicked')
			position += get_local_mouse_position()
	else:
		print('clicked')
		
		
		

	
	
