class_name Wheel

extends Control

class SectionToWeight:
	var section:Section
	var weight:float
	var color:Color
	var strength:int
	
	var label:Label
	
	func _init(section_:Section, weight_:float, color_:Color,strength_:int = 10):
		section = section_
		section.strength = strength_
		weight = weight_
		color = color_
	
	func clone() -> SectionToWeight:
		var newSection : SectionToWeight = SectionToWeight.new(section.duplicate(), weight, color, strength)
		newSection.label = null;
		return newSection

var rng = RandomNumberGenerator.new()
var currentRotation = 0

@export var maxSpeed:float
@export var startingLabel:Label
@export var maxClick:float = 0.1;
@export var textures:Array[Texture2D]

static var instance:Wheel

var targetOrientation:float;
var currentSpeed:float
var acceleration

var timeToSpinFor:float

var canSpin = true;

var allSections:Array[Wheel.SectionToWeight] : get = getSections
func getSections() -> Array[Wheel.SectionToWeight]:
	return Player.instance.allSections

func center()->Node2D:
	return $TextureRect/Node2D

func NormalizeSections() -> void:
	var total = 0
	for section in allSections:
		total += section.weight
	
	for section in allSections:
		section.weight = 100*section.weight/total

func FixSectionLable(section:SectionToWeight, currentAngle:float, total:float):
	if section.label == null:
		section.label = startingLabel.duplicate()
		self.add_child(section.label)
	
	section.label.rotation_degrees = ((currentAngle-section.weight/2)/total)*360.
	section.label.visible = true;
	
	section.label.text = section.section.GetName()

func ResetRotation():
	currentRotation = 0;
	targetOrientation = 0;
	rotation = 0

func FixWheel():
	var weights:Array[float] = [];
	var colors:Array[Vector4]
	var total = getTotalOfWeights()
	var currentAngle = 0.0
	for section in allSections:
		currentAngle+=section.weight
		weights.append(section.weight)
		
		var currentColor:Color = section.color
		var vector:Vector4 = Vector4(currentColor.r, currentColor.g, currentColor.b,1)
		colors.append(vector)
		
		FixSectionLable(section,currentAngle,total)
	
	$TextureRect.material.set_shader_parameter("weights", weights);
	$TextureRect.material.set_shader_parameter("numberOfSegments", allSections.size());
	$TextureRect.material.set_shader_parameter("colors", colors);
	pass

func AddNewSection(section:Section, weight:float, color:Color, strength:int = 1) -> void:
	Player.instance.add_child(section)
	allSections.append(SectionToWeight.new(section,weight,color, strength))
	#NormalizeSections()
	FixWheel()

func AddNewSectionByPercentage(section:Section, weight:float, color:Color, strength:int = 1) -> void:
	var actualWeight = weight * getTotalOfWeights()
	
	allSections.append(SectionToWeight.new(section,actualWeight,color, strength))
	#NormalizeSections()
	FixWheel()

func NormalizeAndFindSection() ->SectionToWeight:
	while currentRotation>360:
		currentRotation-=360.
	targetOrientation = currentRotation
	rotation_degrees = -currentRotation
	
	var total:float = getTotalOfWeights()
	var sum:float = 0.
	for section in allSections:
		sum += section.weight
		if sum/total>currentRotation/360.:
			return section
	return allSections[allSections.size() - 1]

var currentTimeForClick:float = 0;

func _physics_process(delta: float) -> void:
	if currentSpeed > 0:
		rotation_degrees -= currentSpeed*delta
		currentRotation+=currentSpeed*delta
		currentSpeed += acceleration*delta
		
		currentTimeForClick+= delta
		if currentTimeForClick > maxClick:
			currentTimeForClick = 0;
			$AudioStreamPlayer.play()
		
		if currentSpeed<1:
			currentSpeed=0
			var section:SectionToWeight = NormalizeAndFindSection()
			canSpin = true;
			Events.player_effect_played.emit(section.section.GetEffectText(section.section.strength), section.color)
			await section.section.Selected()
			
			Events.player_turn_ended.emit()

func CalculateAcceleration() ->float:
	return -maxSpeed/timeToSpinFor

func CalculateDistance() -> float:
	var change:float = acceleration*timeToSpinFor*timeToSpinFor*0.5
	var base:float = maxSpeed*timeToSpinFor
	
	return currentRotation+base+change

func Spin() -> void:
	if !canSpin:
		return
	canSpin = false;
	timeToSpinFor = rng.randf_range(1, 2)
	
	acceleration = CalculateAcceleration();
	targetOrientation = CalculateDistance()
	currentSpeed = maxSpeed
	return

static func Lock():
	print("locked")
	instance.canSpin = false;

static func Unlock():
	print("unlocked")
	instance.canSpin = true;

func getTotalOfWeights() ->float:
	var total:float = 0
	
	for section in allSections:
		total+=section.weight
	
	return total

func _ready() -> void:
	instance = self
	
	$TextureRect.material.set_shader_parameter("screenSize", get_window().size);
	FixWheel()

func DoubleSections():
	var sectionsToCopy = allSections.size()
	
	for index:int in range(sectionsToCopy):
		if allSections[index].section is Popularity:
			continue
		AddNewSection(allSections[index].section,allSections[index].weight,allSections[index].color,10)
	

func StartHighlighting():
	$TextureRect.material.set_shader_parameter("toHighlight", true);

func StopHighlighting():
	$TextureRect.material.set_shader_parameter("toHighlight", false);

func SetHighlightingAngle(angle:float):
	$TextureRect.material.set_shader_parameter("angleToHighlight", angle);

func boostSection(section:Section, amount:float) -> void:
	var total = getTotalOfWeights()
	
	for sectionInfo in allSections:
		
		if(sectionInfo.section == section):
			var difference = amount*getTotalOfWeights();
			sectionInfo.weight += difference
		
		if sectionInfo.weight/total > 0.5 and sectionInfo.section is Popularity:
			$"../WinScreen".visible = true;
			$"../WinScreen".startMenu(true)
	
	FixWheel()

func GetSectionByAngle(angle:float) -> Section:
	var total:float = getTotalOfWeights();
	var currentCount:float = 0.0
	
	for section_ in allSections:
		currentCount+= section_.weight;
		if currentCount/total > angle/(2*PI):
			return section_.section;
	return allSections[allSections.size()-1].section

func size()->int:
	return allSections.size();

func getNextTexture():
	return textures[size()%5]

func Lose():
	%WinScreen.startMenu(false)

func boostSectionStrength(section:Section, amount:float):
	
	for sectionInfo in allSections:
		
		if(sectionInfo.section == section):
			sectionInfo.section.strength += amount*float(sectionInfo.section.strength)
	
	FixWheel()
