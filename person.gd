extends Node3D


@export var label : Label3D

var score : float

var m_names : Array[String] = ["James", "Michael", "John", "Robert", "David", "William", "Richard", "Joseph", "Thomas", "Christopher",
	"Charles", "Daniel", "Matthew", "Anthony", "Mark", "Steven", "Andrew", "Donald", "Joshua", "Paul",
	"Kevin", "Kenneth", "Brian", "Timothy", "Ronald", "Jason", "George", "Edward", "Jeffrey", "Jacob",
	"Ryan", "Nicholas", "Gary", "Eric", "Jonathan", "Stephen", "Larry", "Justin", "Benjamin", "Scott",
	"Brandon", "Samuel", "Alexander", "Gregory", "Patrick", "Jack", "Frank", "Raymond", "Dennis", "Aaron",
	"Tyler", "Jerry", "Jose", "Nathan", "Adam", "Henry", "Zachary", "Douglas", "Peter", "Noah",
	"Ethan", "Kyle", "Christian", "Jeremy", "Austin", "Keith", "Sean", "Terry", "Roger", "Dylan",
	"Walter", "Gerald", "Jordan", "Gabriel", "Carl", "Bryan", "Jesse", "Logan", "Lawrence", "Elijah",
	"Arthur", "Bruce", "Harold", "Billy", "Liam", "Alan", "Juan", "Joe", "Mason", "Lucas",
	"Randy", "Willie", "Wayne", "Vincent", "Caleb", "Albert", "Luke", "Isaac", "Bradley", "Cameron"]
	
var f_names : Array[String] = ["Mary", "Patricia", "Jennifer", "Linda", "Elizabeth", "Barbara", "Susan", "Jessica", "Karen", "Sarah",
	"Lisa", "Nancy", "Sandra", "Ashley", "Emily", "Kimberly", "Michelle", "Donna", "Margaret", "Carol",
	"Betty", "Amanda", "Melissa", "Deborah", "Stephanie", "Rebecca", "Sharon", "Cynthia", "Laura", "Amy",
	"Kathleen", "Angela", "Emma", "Shirley", "Dorothy", "Brenda", "Nicole", "Pamela", "Samantha", "Anna",
	"Olivia", "Katherine", "Christine", "Debra", "Rachel", "Maria", "Carolyn", "Janet", "Heather", "Diane",
	"Julie", "Catherine", "Victoria", "Joyce", "Lauren", "Kelly", "Christina", "Helen", "Joan", "Hannah",
	"Judith", "Andrea", "Evelyn", "Megan", "Cheryl", "Ruth", "Virginia", "Sophia", "Madison", "Jacqueline",
	"Abigail", "Isabella", "Teresa", "Sara", "Charlotte", "Janice", "Kathryn", "Martha", "Gloria", "Ann",
	"Judy", "Amber", "Danielle", "Denise", "Grace", "Julia", "Natalie", "Diana", "Marilyn", "Brittany",
	"Beverly", "Alice", "Theresa", "Jean", "Kayla", "Alexis", "Frances", "Ava", "Tiffany", "Lori"]

var number_of_statements = 3

var statements : Array[String] 

var persons_name : String

var male : bool   #true = male    false = female

var type_of_statement : Array[String] = ["saved" , "helped", "was charged for", "rescued", "scammed", "frequency", "frequency", "frequency", "was charged for"]
var rated_type_of_statement : Array[float] = [3, 1.5, -2, 2, -1, 1, 1, 1, -2]

# for people when it needs to start with "their" so for example their family or their Mom
var people : Array[String] = ["whole family", "Dad", "Mom", "sister", "brother", "friend", "nemesis", "arch enemy", "pet dog", "pet cat", "pet hamster", "pet goldfish", "best friend", "aunt", "uncle", "grandpa", "grandma", "roommate", "cousin", "pet lizard", "pet parrot", "rival", "neighbor"]
var rated_people : Array[float] = [5, 3, 3, 3, 3, 3, 4, 4, 1, 1, .5, .2, 3, 3, 3, 3, 3, 2, 3, .4, .6, 3.5, 2]

# people when it can start with "a" e.g. a friend or a random person
var a_people : Array[String] = ["friend", "random person", "family member", "brother", "sister", "child", "serial killer", "stranger", "coworker", "neighbor", "classmate", "tourist", "delivery driver", "bank robber", "con artist"]
var rated_a_people : Array[float] = [3, 2, 3, 3, 3, 3, -5, 2, 2, 2, 2, 2, 2, -3, -3]

# groups/ some kind of thing that follows "their" e.g. their country, or their school
var groups : Array[String] = ["country", "household", "community", "town", "school", "workplace", "university", "neighborhood", "club", "team", "village", "guild"]
var rated_groups : Array[float] = [6, 4, 4.5, 4, 3.5, 3, 3.5, 3.5, 2, 2.5, 4.5, 2]

#adjectives to describe something like a disaster from the disasters list
@export var bad_adjectives : Array[String] = ["horrific" ,"huge", "dangerous", "destructive", "life threatening", "deadly", "catastrophic", "chaotic", "severe", "terrible", "freak", "sudden"]
var rated_bad_adjectives : Array[float] = [2.5, 1.5, 2, 2.5, 3, 3.5, 4, 1.5, 2, 2, 1.2, 1.3]

# name was charged for "whatever the crime is" person the crime was against or disadvantaged, this needs to end in some kind of way of saying who the crime effected e.g. "stealing from " person or "insider trading which disadvantaged ", this one also needs to end in a space
var crimes : Array[String] = ["assault on ", "stealing from ", "insider trading which disadvantaged ", "murder of ", "kidnapping ", "trespassing on the property of ", "crashing a car into ", "blackmailing ", "defrauding ", "harassing ", "sabotaging ", "conning "]
var rated_crimes : Array[float] = [5, 2, 2, 20, 15, 1, 4, 4, 3, 2.5, 3.5, 2.5]

# just needs to work so that its saved froma a "bad_adjective" "disaster" it would be best if it is a disaster that works with the adjectives in the bad_adjectives list
var disasters : Array[String] = ["fire", "tornado", "armed robber", "hostage situation", "flood", "tsunami", "earthquake", "blizzard", "mudslide", "wildfire", "heatwave", "sinkhole"]
var rated_disaster : Array[float] = [1, 1.5, 2, 3, 1, 2, 2.5, 1.5, 2, 1.8, 1.2, 2]

# this one is for a crime commited against whoever is in this catagory
var person_general : Array[String] = ["a child", "a random person", "an elderly person", "an innocent citizen", "a known serial killer", "a thief", "a scammer", "a sleeping bear", "a grumpy landlord", "a rival", "a petty pickpocket", "a stray cat"]
var rated_person_general : Array[float] = [3, 2, 2.5, 2, -2, .02, .1, -0.5, .1, .5, .2, 1.5]

var things_to_steal : Array[String] = ["1 billion dollars", "1 dollar", "shoes", "clothes", "pants", "credit card", "phone", "15 dollars", "1 thoasand dollars", "1 million dollars", "50 cents", "left shoe", "toaster", "gaming PC", "500 dollars", "golden trophy", "bag of pretzels"]
var rated_things_to_steal : Array[float] = [10, .2, 1, 1.5, 1.2, 3, 2.5, .5, 2, 5, .1, .3, .8, 3, 1.5, 4, .4]

var frequencies : Array[String] = [ "regularly", "occassionally", "frequently", "seldom"]
var rated_frequencies : Array[float] = [1.5, 1.5, .5, 1, 2.5, 0, 3, .3, 2, .4]

var things_frequently_done : Array[String] = ["littered", "volunteered", "got into fights", "jaywalked", "lied about reading the terms and conditions", "adopted a stray", "double-dipped a chip", "started a cult", "helped an old lady cross the street", "stole office supplies", "replied all to a company-wide email", "planted a tree", "faked a sick day", "returned a shopping cart", "got banned from an all-you-can-eat buffet", "donated blood", "ate someone else's lunch from the office fridge", "fought a goose", "paid for the person behind them in the drive-thrus", "forgot to unmute on a Zoom calls", "evaded tax", "rescued turtles from the road", "ghosted dentist appointments", "started pyramid schemes", "tipped 100%", "clapped when the plane landed", "argued with a pigeon", "bought snacks for the whole team", "spilled coffee on their own shirt", "left a 5-star review for a terrible restaurant", "put pineapple on pizza", "helped a lost tourist find their hotel", "hoarded free ketchup packets", "mowed their neighbor's lawn", "skipped leg day"]
var rated_things_frequently_done : Array[float] = [-1.5, 2.5, -2, -.5, -.3, 3, -.5, -5, 2.5, -1, -.8, 2.5, -.5, 1.5, -1, 3, -1.5, -1, 2, -.2, -4, 2.5, -.5, -3.5, 2.5, .2, -.4, 2, -.3, .5, -.2, 2, -.4, 2, -.3]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	male = bool(randi() & 1)
	if male:
		persons_name = m_names.pick_random()
	else:
		persons_name = f_names.pick_random()
	number_of_statements = randi_range(3, 5)
	statements.resize(number_of_statements)
	statements.fill("")
	
	print(str(persons_name))
	
	put_on_left(true)
	
	
	for i in range(number_of_statements - 1):
		var type = type_of_statement.pick_random()
		if type == "saved":
			var person_they_helped = people.pick_random()
			var disaster = disasters.pick_random() 
			var adjective = bad_adjectives.pick_random()
			statements[i] = str(persons_name + " " + type + " their " + person_they_helped + " from a " + adjective + " " + disaster + ".")
			print(statements[i])
			score += rated_type_of_statement[type_of_statement.find(type)] * rated_people[people.find(person_they_helped)] * rated_disaster[disasters.find(disaster)] * rated_bad_adjectives[bad_adjectives.find(adjective)]
			
		if type == "helped":
			var person_they_helped = groups.pick_random()
			var disaster = disasters.pick_random() 
			var adjective = bad_adjectives.pick_random()
			statements[i] = str(persons_name + " " + type + " their " + person_they_helped + " from a " + adjective + " " + disaster + ".")
			print(statements[i])
			score += rated_type_of_statement[type_of_statement.find(type)] * rated_groups[groups.find(person_they_helped)] * rated_disaster[disasters.find(disaster)] * rated_bad_adjectives[bad_adjectives.find(adjective)]
		if type == "was charged for":
			var crime = crimes.pick_random()
			var target = person_general.pick_random()
			statements[i] = str(persons_name + " " + type + " " + crime + target  + ".")
			print(statements[i])
			score += rated_type_of_statement[type_of_statement.find(type)] * rated_crimes[crimes.find(crime)] * rated_person_general[person_general.find(target)]
		if type == "rescued":
			var person_they_helped = person_general.pick_random()
			var disaster = disasters.pick_random() 
			var adjective = bad_adjectives.pick_random()
			statements[i] = str(persons_name + " " + type + " " + person_they_helped + " from a " + adjective + " " + disaster + ".")
			print(statements[i])
			score += rated_type_of_statement[type_of_statement.find(type)] * rated_person_general[person_general.find(person_they_helped)] * rated_disaster[disasters.find(disaster)] * rated_bad_adjectives[bad_adjectives.find(adjective)]
		if type == "scammed":
			var person_they_helped = person_general.pick_random()
			var thing = things_to_steal.pick_random() 
			var adjective = bad_adjectives.pick_random()
			statements[i] = str(persons_name + " " + type + " " + person_they_helped + " and stole their " + thing + ".")
			print(statements[i])
			score += rated_type_of_statement[type_of_statement.find(type)] * rated_person_general[person_general.find(person_they_helped)] * rated_things_to_steal[things_to_steal.find(thing)]
		if type == "frequency":
			var freq = frequencies.pick_random()
			var act = things_frequently_done.pick_random()
			statements[i] = str(persons_name + " " + freq + " " + act + ".")
			print(statements[i])
			score += rated_type_of_statement[type_of_statement.find(type)] * rated_frequencies[frequencies.find(freq)] * rated_things_frequently_done[things_frequently_done.find(act)]
			
			
	var final_text = persons_name + "\n" + "\n".join(statements) + "\n Ethical score : " + str(score) 
	label.text = final_text
	
func show_label(show : bool):
	if show:
		label.visible = true
	else:
		label.visible = false
		
func put_on_left(left : bool):
	if left:
		label.global_position = %LeftPos.global_position
	else:
		label.global_position = %RightPos.global_position
		
