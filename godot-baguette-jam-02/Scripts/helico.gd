extends CharacterBody3D

@onready var player = get_parent().get_node("Player")
@onready var tele = get_parent().get_node("Television")
@onready var fenetre = get_parent().get_node("Fenetre")

@onready var deplace_helico: AnimationPlayer = $AnimationPlayer_helico
@onready var anim_helico_ailes: AnimationPlayer = $helico_03/AnimationPlayer
@onready var anim_helico_rotor: AnimationPlayer = $helico_03/AnimationPlayer_R

var player_near: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	deplace_helico.play("deplacement_helico")
	anim_helico_ailes.play("ailes_tournent")
	anim_helico_rotor.play("rotor_queue_tourne")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	# Lance les animations selon le score.
	if (Input.is_action_just_pressed("Stop") and player_near == true):
		deplace_helico.pause()
		anim_helico_ailes.pause()
		anim_helico_rotor.pause()
		position.y = 0

func _on_area_player_body_entered(body: Node3D) -> void:
	if(body.name=="Helico"):
		player_near = true
		return

func _on_area_player_body_exited(body: Node3D) -> void:
	if(body.name=="Helico"):
		player_near = false
		return
