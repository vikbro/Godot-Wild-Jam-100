class_name Wheel

extends Control

class SectionToWeight:
	var section:Section
	var weight:float
	var color:Color
	var strength:float
	
	func _init(section_:Section, weight_:float, color_:Color,strength_:float):
		section = section_
		weight = weight_
		color = color_
		strength = strength_

var allSections:Array[SectionToWeight]
var rng = RandomNumberGenerator.new()
var currentRotation = 0

@export var maxSpeed:float
@export var playerStats:Stats

static var instance:Wheel

var targetOrientation:float;
var currentSpeed:float
var acceleration

var timeToSpinFor:float

var canSpin = true;

func NormalizeSections() -> void:
	var total = 0
	for section in allSections:
		total += section.weight
	
	for section in allSections:
		section.weight = 100*section.weight/total

func FixWheel():
	var weights:Array[float] = [];
	var colors:Array[Vector4]
	for section in allSections:
		weights.append(section.weight)
		
		var currentColor:Color = section.color
		var vector:Vector4 = Vector4(currentColor.r, currentColor.g, currentColor.b,1)
		colors.append(vector)
	
	$TextureRect.material.set_shader_parameter("weights", weights);
	$TextureRect.material.set_shader_parameter("numberOfSegments", allSections.size());
	$TextureRect.material.set_shader_parameter("colors", colors);
	pass

func AddNewSection(section:Section, weight:float, color:Color) -> void:
	allSections.append(SectionToWeight.new(section,weight,color,10))
	#NormalizeSections()
	FixWheel()

func NormalizeAndFindSection() ->SectionToWeight:
	while currentRotation>360:
		currentRotation-=360.
	targetOrientation = currentRotation
	rotation_degrees = currentRotation
	
	var total:float = getTotalOfWeights()
	var sum:float = 0.
	for section in allSections:
		sum += section.weight
		if sum/total<currentRotation/360.:
			return section
	return allSections[allSections.size() - 1]


func _physics_process(delta: float) -> void:
	if currentSpeed > 0:
		rotation_degrees += currentSpeed*delta
		currentRotation+=currentSpeed*delta
		currentSpeed += acceleration*delta
		
		if currentSpeed<1:
			var section:SectionToWeight = NormalizeAndFindSection()
			section.section.Selected(section.strength)

func CalculateAcceleration() ->float:
	return -maxSpeed/timeToSpinFor

func CalculateDistance() -> float:
	var change:float = acceleration*timeToSpinFor*timeToSpinFor*0.5
	var base:float = maxSpeed*timeToSpinFor
	
	return currentRotation+base+change

func Spin() -> void:
	if !canSpin:
		return
	timeToSpinFor = rng.randf_range(5, 8)
	
	acceleration = CalculateAcceleration();
	targetOrientation = CalculateDistance()
	currentSpeed = maxSpeed
	return

func Lock():
	canSpin = false;

func Unlock():
	canSpin = true;

func getTotalOfWeights() ->float:
	var total:float = 0
	
	for section in allSections:
		total+=section.weight
	
	return total

func _ready() -> void:
	instance = self
