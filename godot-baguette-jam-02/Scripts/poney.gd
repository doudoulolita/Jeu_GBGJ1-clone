extends CharacterBody3D

@onready var player = get_parent().get_node("Player")
@onready var tele = get_parent().get_node("Television")

@onready var deplace_poney: AnimationPlayer = $AnimationPlayer_poney
@onready var anim_poney: AnimationPlayer = $poney_07/AnimationPlayer

var player_near_poney: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
		deplace_poney.play("poney_deplacement")
		anim_poney.play("poney_marche")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	if (Input.is_action_just_pressed("Stop") and player_near_poney == true):
		deplace_poney.pause()
		anim_poney.pause()

func _on_area_player_body_entered(body: Node3D) -> void:
	if(body.name=="Poney"):
		player_near_poney = true


func _on_area_player_body_exited(body: Node3D) -> void:
	if(body.name=="Poney"):	
		player_near_poney = false
