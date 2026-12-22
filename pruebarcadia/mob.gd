extends RigidBody2D



func _ready() -> void:
	var mob_types = Array($AnimatedSprite2D.sprite_frames.get_animation_names()) #Creamos un array de animaciones de animaciones, 
	$AnimatedSprite2D.animation = mob_types.pick_random() #Elegimos una animacion ramdon de la lista 
	$AnimatedSprite2D.play() #La empezamos


func _process(delta: float) -> void:
	pass


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free() #Elimina el nodo en el momento que sale de la pantalla
