extends CharacterBody3D

@export var mouse_sensitivity := 0.002

@onready var count = get_parent().get_node("Television/Label3D") as Label3D

@onready var anim: AnimationPlayer = $PereNOEL8/AnimationPlayer
@onready var anim2: AnimationPlayer = $PereNOEL8/AnimationPlayer2

var score = 0

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	score = 0
	count.text = "touche P pour figer"

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		return

	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseButton and event.pressed:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		return
	

	if event is InputEventMouseMotion:
		# Yaw uniquement (axe Y)
		rotate_y(-event.relative.x * mouse_sensitivity)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY		
		


	var input_dir := Input.get_vector("Left", "Right", "Up", "Down")
	
		
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		anim.play("rig_pere_noelAction")
				
		if Input.is_action_just_pressed("Left"):
			$PereNOEL8.rotation.y = deg_to_rad(-90)
		if Input.is_action_just_pressed("Right"):
			$PereNOEL8.rotation.y = deg_to_rad(90)
		if Input.is_action_just_pressed("Up"):
			$PereNOEL8.rotation.y = deg_to_rad(180)
		if Input.is_action_just_pressed("Down"):
			$PereNOEL8.rotation.y = deg_to_rad(0)
			
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)	
	move_and_slide()   


func _on_area_poney_body_entered(body: Node3D) -> void:
	if(body.name=="Player" and Input.is_action_pressed("Attack")):
		print("P")
		$PereNOEL8.rotation.y = deg_to_rad(0)
		anim2.play("rig_pere_noel_baisse")	
		anim.pause()
		print("poney touché")		
		score = 1
		count.text += "\n1 poney"
		print(score)


func _on_area_bonhomme_body_entered(body: Node3D) -> void:
	if(body.name=="Player" and Input.is_action_pressed("Attack")):
		$PereNOEL8.rotation.y = deg_to_rad(0)
		anim2.play("rig_pere_noel_baisse")	
		anim.pause()
		print("bonhomme touché")
		score = 2
		count.text += "\n1 bonhomme"
		print(score)


func _on_area_patate_body_entered(body: Node3D) -> void:
	if(body.name=="Player" and Input.is_action_pressed("Attack")):
		$PereNOEL8.rotation.y = deg_to_rad(0)
		anim2.play("rig_pere_noel_baisse")	
		anim.pause()
		print("mr patate touché")
		score = 3
		count.text += "\n1 mr Patate"
		print(score)
