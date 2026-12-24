extends CharacterBody3D

@export var mouse_sensitivity := 0.002

@onready var count = get_parent().get_node("Television/Label3D") as Label3D

@onready var boss = get_parent().get_node("Boss")

@onready var Player = $PereNOE12

# Players des animations du joueur
@onready var anim: AnimationPlayer = $PereNOE12/AnimationPlayer
@onready var anim2: AnimationPlayer = $PereNOE12/AnimationPlayer2
@onready var anim3: AnimationPlayer = $PereNOE12/AnimationPlayer3
@onready var anim_combat: AnimationPlayer = $PereNOE12/AnimationPlayer4
@onready var anim_attaque: AnimationPlayer = $PereNOE12/AnimationPlayer5
@onready var anim_sucredorge: AnimationPlayer = $PereNOE12/AnimationPlayer6

var score = 0

var speed = 5.0
const JUMP_VELOCITY = 4.5

var player_near: bool = false
var player_near_toy: bool = false

var toy = ""

func _ready() -> void:
	
	# Gestion des mouvements de la souris
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	score = 0


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		return

	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseButton and event.pressed:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		return

	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)

func _physics_process(_delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * _delta

	# Saut
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		anim2.play("rig_pere_noel_jump")

	# Récupère les touches de clavier
	var input_dir := Input.get_vector("Left", "Right", "Up", "Down")

	# déplacement du joueur en fonction des touches ZSQD
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if not direction == Vector3(0, 0, 0):
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed		

		# Lance l'animation de marche
		if anim.current_animation != "rig_pere_noelAction":
			anim.play("rig_pere_noelAction")

		# Tourne le joueur dans la bonne direction		
		Player.rotation.y = deg_to_rad(180.0)
		
		if(Input.is_action_pressed("Right")):
			Player.rotation.y = deg_to_rad(90)
		if(Input.is_action_pressed("Left")):
			Player.rotation.y = deg_to_rad(-90)
		if(Input.is_action_pressed("Down")):
			Player.rotation.y = deg_to_rad(0)			
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
		anim.pause()

	# Lancement de l'animation de combat avec la touhe B
	if (Input.is_action_pressed("Attack") and player_near == true):
		anim_combat.play("rig_pere_noel_combat_debut")
		anim_sucredorge.play("sucre_orge_aggrandissement")
		anim_attaque.play("rig_pere_noel_attaque")
		var target_pos := Vector3(boss.global_position.x, boss.global_position.y, boss.global_position.z)
		look_at(target_pos, Vector3.UP)	
	
	# Immobilisation des jouets avec	la touche J
	if (Input.is_action_just_pressed("Stop") and player_near_toy == true):
		$PereNOE12.rotation.y = deg_to_rad(0)
		anim2.play("rig_pere_noel_baisse")
		
		match toy :
			"poney" :
				score += 1
				count.text += "\n1 poney\n"
			"bonhomme" :
				score += 2
				count.text += "\n1 bonhomme\n"
			"patate" :
				score += 3
				count.text += "\n1 mr Patate\n"
			"voiture" :
				score += 4
				count.text += "\n1 voiture\n"
			"helico" :
				score += 5
				count.text += "\n1 hélico\n"		
		count.text += str(score)
	move_and_slide()

# Gestion entrée dans l'Area3D des jouets
func _on_area_poney_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = true
		toy = "poney"
		
func _on_area_bonhomme_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = true
		toy = "bonhomme"

func _on_area_patate_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = true
		toy = "patate"

func _on_area_voiture_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = true
		toy = "voiture"

func _on_area_3d_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = true
		toy = "helico"

# Gestion sortie de l'area3D des jouets
func _on_area_poney_body_exited(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = false

func _on_area_bonhomme_body_exited(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = false

func _on_area_patate_body_exited(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = false

func _on_area_voiture_body_exited(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = false

func _on_area_3d_body_exited(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near_toy = false
		
# Gestion collision boss
func _on_area_boss_body_entered(body: Node3D) -> void:
	if(body.name=="Player"):
		player_near = true
