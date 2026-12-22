extends Area2D

signal hit
@export var speed = 400
var screen_size

# El metodo _ready es el metodo que instancia un nodo dentro de un arbol de secuencias, vease el nodo como el jugador, colison, etc. Y el arbol como el entorno en el que se ejecutan estos nodos como el area2d, etc.
func _ready() -> void:
	screen_size = get_viewport_rect().size 	#get_viewport_rect devuelve un rect2, rectangulo alineado con sus ejes en un espacio 2d (Es decir, los lados son paralelos al eje X y el eje Y)
											#size, en este caso, retorna un vector del tamaño de los lados de un rectangulo tomando como 0 la posicion de uno de los vertices del rectangulo
	hide()


# El metodo _process es un metodo que se llama en cada frame, sirve para verificar el estado de una instancia, frame, o momento donde el jugador puede realizar o no una accion
# El paso a paso para verificar el proceso:
# Verificar los valores de entrada (Ver si algun valor de entrada corresponde a alguna entrada que tenemos previstas)
# Hacer la accion correspondiente (Si el personaje se mueve hacia la derecha, sumarle 1 a la componente X del nodo el cual estamos moviendo)
# Hacer la animacion correspondiente
func _process(delta):
	var velocity = Vector2.ZERO	#Crea el vector (0,0)
	# Movemos el nodo moviendo el vector y verificando las entradas
	if Input.is_action_pressed("move_right"):	#Input es una objeto hecho para tomar los valores de entrada dados cada frame
		velocity.x += 1
	if Input.is_action_pressed("move_left"):	#is_action_pressed() es un metodo que verifica el valor de entrada dado y lo compara con las acciones que estan en el input map
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):	#En cada condicional verificamos el valor de entrada
		velocity.y += 1	#Y en cada cuerpo del condicional hacemos la accion correspondiente
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
		
	#Ahora solo haria falta hacer la animacion correspondiente de cada input
	if velocity.length() > 0: #length() devuelve la magnitud/norma de un vector
		velocity = velocity.normalized() * speed #Normalizamos el vector para que nos hayan bugs de movimiento cuando presionamos 2 teclas a la simultaneamente, importante tener en cuenta la speed
		$AnimatedSprite2D.play() #Llamamos los sprites de animacions previamente cargados y los iniciamos
	else:
		$AnimatedSprite2D.stop() #Paramos los sprites de animaciones previamente cargados
		#NOTA $ y getNode() son lo mismo entonces nosotros tambien podriamos hacer getNode(AnimatedSprite2D).play
	#Ahora, actualicemos la posicion del nodo y limitemos la zona de movimiento del nodo
	position += velocity * delta #Le sumamos a la posicion el vector de movimiento que tenemos muliplicado por delta, que se refiere a la longitud del frame
	position = position.clamp(Vector2.ZERO, screen_size) #La funcion clamp() limita el movimiento del nodo, colocando limites en las coordenadas especificadas
	#Ahora acomodaremos las animaciones del nodo
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_v = false
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = velocity.y > 0
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false
		


func _on_body_entered(body: Node2D) -> void:
	hide() #Esconde, literal esconde
	hit.emit() #Emitimos una señal con el .emit()
	$CollisionShape2D.set_deferred("disabled", true) #el metodo set_deferred asigna valores al nodo/propiedad de nodo la cual hace referencia

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false
