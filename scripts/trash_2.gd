extends Area2D
signal selectedby_mouse
var selected = false
var position_changed = false
var speed = 5	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	var direction = Vector2.DOWN
	
	position += speed*delta*direction
	
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("select") and position_changed==false:
		print('selected')
		selected = true
		selectedby_mouse.emit()
		
func _input(event: InputEvent) -> void:
	if selected==true and event.is_action_pressed("change_position"):
		global_position.x += get_local_mouse_position().x	
		print('changed')
		speed = 50
		position_changed=true
		selected= false	
