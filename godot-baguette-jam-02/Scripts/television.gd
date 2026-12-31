extends Node3D

@onready var count = get_parent().get_node("Television/Label3D") as Label3D

@onready var player = get_parent().get_node("Player")
@onready var boss = get_parent().get_node("Boss")

@onready var  poney = get_parent().get_node("Poney")
@onready var  bonhomme = get_parent().get_node("Bonhomme")
@onready var  patate = get_parent().get_node("Patate")
@onready var  voiture = get_parent().get_node("Voiture")
@onready var  helico = get_parent().get_node("Helico")

var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	count.text = ""
	score = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	# scores affichés en fonction du jouet
	if (Input.is_action_just_pressed("Stop") and poney.player_near == true):
		score += 1
		count.text = str(score)
		count.text += "\n1 poney \n"

			
	if (Input.is_action_just_pressed("Stop") and bonhomme.player_near == true):
		score += 2
		count.text = str(score)
		count.text += "\n1 bonhomme \n"		

	if (Input.is_action_just_pressed("Stop") and patate.player_near == true):
		score += 3
		count.text = str(score)
		count.text += "\n1 mr Patate \n"		
		
	if (Input.is_action_just_pressed("Stop") and voiture.player_near == true):
		score += 4
		count.text = str(score)
		count.text += "\n1 voiture \n"			
		
	if (Input.is_action_just_pressed("Stop") and helico.player_near == true):
		score += 5
		count.text = str(score)
		count.text += "\n1 helico \n"	
	
	# scores affichés en fonction descoups donnés pendant le combat
	if (player.player_combat_boss == true):	
		count.text = "coups père Noel = "+ str(player.coups_donnes)
		count.text += " \ncoups boss = " + str(boss.coups_boss)

	if(player.player_fin_combat == true):
		if(player.coups_donnes > boss.coups_boss):
			count.text = "Gagné !"
		elif(player.coups_donnes < boss.coups_boss):
			count.text = "Perdu !"
		elif(player.coups_donnes == 0 and boss.coups_boss== 0):
			count.text = "Combat nul !"
		elif(player.coups_donnes == boss.coups_boss):
			count.text = "Ex-aequo !"
