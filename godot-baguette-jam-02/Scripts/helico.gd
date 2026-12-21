extends CharacterBody3D

@onready var player = get_parent().get_node("Player")

@onready var anim_helico: AnimationPlayer = $AnimationPlayer_helico
@onready var anim_helico_ailes: AnimationPlayer = $helico_03/AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	if(player.score==0):
		print(player.score)
		anim_helico.play("deplacement_helico")
	else:
		if(player.score == 5):
			anim_helico.pause()
