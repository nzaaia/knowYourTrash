extends Area2D
#signal gameover
var recyclable = ['plastic','glass','paper','metal']

func _on_body_entered(body: Node2D) -> void:
	#if body:
		#body.get_node('Area2D').get_child(0).disabled= true  # Assuming this part works and child supports set_pickable
	

	if body.type not in recyclable:
		time_reduced()
		print(TrashInfo.gametime)
		%incorrect.play()
	else:
		TrashInfo.score += 20
		%correct.play()
	body.queue_free()		
		
func time_reduced():
	if TrashInfo.gametime > 20:
		TrashInfo.gametime-=20
	else:
		TrashInfo.gametime=0	
	
	
	
	
	
	#var time = %gametimer.wait_time
	#time -=20
	#%gametimer.set_wait_time(time)
	#if time > 0.05:
		#
		#%gametimer.start()
		#print(%gametimer.wait_time)
		#if time < 20:
			#%gametimer.set_wait_time(0.05)
			#%gametimer.start()	
