extends CharacterBody3D

@onready var player = get_parent().get_node("Player")

@onready var deplace_patate: AnimationPlayer = $AnimationPlayer_patate
@onready var anim_patate: AnimationPlayer = $MR_PATATE_05/AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	deplace_patate.play("mr_patate_deplacement")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	# Lance les animations selon le score.
	if(player.score==0):
		print(player.score)
		deplace_patate.play("mr_patate_deplacement")
		anim_patate.play("rig_mr_patate_marche")
	elif(player.score == 3):
			anim_patate.pause()
			deplace_patate.pause()
