class_name Stats

extends Node

@export var maxHP:int
@export var isPlayer:bool

var poison:int
var currentHP:int
#idk what this should do
var shield

func _ready() -> void:
	currentHP = maxHP

func TakeDamage(amount:int):
	currentHP-=amount;
	if currentHP<=0:
		Die()

func Die():
	pass

func Heal(amount:int):
	currentHP+=amount
	if(currentHP>maxHP):
		currentHP = maxHP
