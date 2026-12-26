extends CharacterBody3D

@onready var player = get_parent().get_node("Player")
@onready var tele = get_parent().get_node("Television")

@onready var deplace_bonhomme: AnimationPlayer = $AnimationPlayer_bonhomme
@onready var anim_bonhomme: AnimationPlayer = $jouet_humain_04/AnimationPlayer

var player_near_bonhomme : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
		deplace_bonhomme.play("bonhomme_deplacement")
		anim_bonhomme.play("rig_bonhomme_marche")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	if (Input.is_action_just_pressed("Stop") and player_near_bonhomme == true):
		deplace_bonhomme.pause()
		anim_bonhomme.pause()

func _on_area_player_body_entered(body: Node3D) -> void:
	if(body.name == "Bonhomme"):
		player_near_bonhomme = true


func _on_area_player_body_exited(body: Node3D) -> void:
	if(body.name == "Bonhomme"):
		player_near_bonhomme = false
