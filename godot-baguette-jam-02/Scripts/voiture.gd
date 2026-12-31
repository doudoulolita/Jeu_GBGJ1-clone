extends CharacterBody3D

@onready var player = get_parent().get_node("Player")
@onready var tele = get_parent().get_node("Television")
@onready var fenetre = get_parent().get_node("Fenetre")

@onready var anim_voiture: AnimationPlayer = $AnimationPlayer_voiture
@onready var anim_voiture_AV : AnimationPlayer = $Voiture_03/AnimationPlayer
@onready var anim_voiture_AR : AnimationPlayer = $Voiture_03/AnimationPlayerAR

var player_near: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim_voiture.play("Voiture_deplacement")
	anim_voiture_AV.play("roues_avant_tournent")
	anim_voiture_AR.play("roues_arrieres_tournent")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	if (Input.is_action_just_pressed("Stop") and player_near == true):
		anim_voiture.pause()
		anim_voiture_AV.pause()
		anim_voiture_AR.pause()

func _on_area_player_body_entered(body: Node3D) -> void:
	print("voiture 1")
	if(body.name == "Voiture"):
		print("voiture 2")
		player_near = true
		return

func _on_area_player_body_exited(body: Node3D) -> void:
	if(body.name == "Voiture"):
		player_near = false
		return
