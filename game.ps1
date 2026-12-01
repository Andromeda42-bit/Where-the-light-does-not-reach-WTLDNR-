# Player stats inital
$health = 100
$energy = 80
$hunger = 20
$thirst = 30
$Cinders = 20

# for the days
$day = 1
$actleft = 2

# Character trust
$MiraTrust = 25
$EliasTrust = 40
$SeraTrust = 50
$RowanTrust = 60

#Limits
if ($MiraTrust -gt 100)
 {$MiraTrust = 100}
if ($MiraTrust -lt 0)
 {$MiraTrust = 0}

if ($EliasTrust -gt 100)
 {$EliasTrust = 100}
if ($EliasTrust -lt 0)
 {$EliasTrust = 0}

if ($SeraTrust -gt 100)
 {$SeraTrust = 100}
if($SeraTrust -lt 0)
 {$SeraTrust = 0}

if ($RowanTrust -gt 100)
 {$RowanTrust = 100}
if ($RowanTrust -lt 0)
 {$RowanTrust = 0}

 function checkstats
{
if ($script:health -gt 100)
 {$health = 100}
if($script:health -lt 0)
 {$health = 0}

if ($energy -gt 100)
 {$script:energy = 100}
if($energy -lt 0)
 {$script:energy = 0}

if ($hunger -gt 100)
 {$script:hunger = 100}
if($hunger -lt 0)
 {$script:hunger = 0}

if ($thirst -gt 100)
 {$script:thirst = 100}
if($thirst -lt 0)
 {$script:thirst = 0}}

function ShowPlayerStats 
{write-host "Day:" $day
write-host "Health:" $health
write-host "Energy:" $energy
write-host "Hunger:" $hunger
write-host "Thirst:" $thirst
write-host "Cinders:" $Cinders}


Write-Host "Where the sun does not reach (WTSDNR)"
write-host "
INTRODUCTION
"
read-host "Press Enter to continue."
$name = Read-Host "Let your name be known"
Write-Host "
Welcome, $name..."
read-host "Press Enter to continue."

write-host "........."
write-host "You open you eyes..."
write-host "It's dark. You can barely see anything.
The air smells of damp stone. You hear water dropping nearby."
write-host "'Where am i?' you wonder. You sit up and look around. You can barely see anything.
'The night sky hasn't been so dark in ages...', you think as you look around once more.
Just then, your vision starts to adapt. Your eyes narrow. 
This... this doesn't seem like the normal outside world...
Your hand reaches out and touches the nearest surface. Is that stone?"
read-host "Press Enter to continue."
write-host "
------------------------------------------------
Chapter 1
------------------------------------------------"

write-host "You decide it's time to move..."
write-host "In the distance, you notice two things.

1. A narrow passage that leads deeper into the cavern.

2. A faint light coming from behind some giant rock formation.
"
$pathchoice = ""
while ($pathchoice -ne "1" -and $pathchoice -ne "2")
 {$pathchoice = read-host "Where do you go?"
 if ($pathchoice -ne "1" -and $pathchoice -ne "2") 
  {write-host "Hmm... Maybe you should think it over."}}

if ($pathchoice -eq "1") 
{write-host "
Carefully, you enter the passage. 
...
The air becomes colder."
write-host "In the distance, you notice a siluette. Slowly, you step closer.
The siluette of a frail woman reveals itself. Immediately after noticing you, 
her dark brown eyes narrow and she quickly hides a worn piece of paper behind her back.
She doesn't utter a word, so you decide to speak first."
write-host "What do you say?

1. You're trying to read that map, aren't you? I think i can help.

2. Why are you hiding that?"
$dchoice = ""
while ($dchoice -ne "1" -and $dchoice -ne "2")
 {$dchoice = read-host "You decide to say"
 if ($dchoice -ne "1" -and $dchoice -ne "2")
  {write-host "Hmm... maybe you should think it over."}}

  #MIRA

if ($dchoice -eq "1")
 {write-host "The girl turns away, embarassed. 'No... I'm fine. 
And how would a newcomer like you be of help anyway?' She pauses and seems to be thinking of something.
'I haven't seen you before. You're new here, aren't you?' 
She doesn't wait for your response. 'Anyway... it doesn't matter.' 
She pauses, realising she might've sounded a little too harsh. 
'I appreciate you wanting to help, but i don't think you'll be able to understand the map."
$MiraTrust += 5
write-host "The girl seems to trust you a little more.
Her trust: $MiraTrust/100"
read-host "Press Enter to continue..."
write-host "She looks at you, as though she wanted to say something.
Just then, a loud toll of a bell can be heard in the distance.
Her face immediately becomes worried. 'We need to run.'
Her eyes scan the souroundings, then land on you.'
'Sorry, I haven't seen you before, so I can't trust you.' She says with guilt.
She hides the map in her bag and begins walking away.
After a few steps, she turns back.
'The bell... It means danger. That's all i can say...'
As those words leave her mouth, her body was already turned away from you.
The girl scutteled away, before you could say anything."}

elseif ($dchoice -eq "2")
 {write-host "She glances at you suspiciously. 'And why do you care? Don't you know the rules here?
In this place, everybody minds their own buisness.'"
$MiraTrust -= 5
write-host "The girl is a little suspicius of you. Her trust: $MiraTrust/100"}
write-host "Suddenly, a bell ringing could be heard. The girl's face immediately hardens.
'I have to go.' She says coldly before turning away from you, walking away in fast, hurried steps."

write-host "You are left in the dark passage alone. You look around.
...
There was a deafening silence. Your hands squeeze together.
There was barely any light left, as the girl walked away with her lantern.
Your survival instincts kick in. You decide to:

1. Follow the girl quietly, so she doesn't notice you

2. Wander deeper into the passage. The girl didn't look welcoming either way..."

$followchoice = ""
while ($followchoice -ne "1" -and $followchoice -ne "2")
 {$followchoice = read-host "You decide that"
 if ($followchoice -ne "1" -and $followchoice -ne "2") 
 {write-host "Hmm.. maybe you should think it over."}}

# TO THE SETTELMENT

if($followchoice -eq "1")
 {write-host "After some hesitation, you start quietly walking after the girl, 
following the light of her lantern.
You try to keep your footsteps light, thus, you can only hear your own breathing.
....
You follow her carefully and soon, the passage starts to widen, the air starts to feel warmer ,
and faint voices echo somwhere ahead.
As you inch closer, you notice... something unusual up ahead.
Light...
Actually,not just one light... but hundreds... hundreds of lights shining somwhere in the distance.
Your pace slows down as you look around you. Your eyes widen.
The walls of the cavern had hunnderds of small, wooden houses. 
Giant, narrow bridges stretched between the walls.
The light that you saw from the distance were coming from the houses, as well as from the lanterns hanging from ropes.
If you would narrow your eyes, you would see people.
Actual people. Just going about their daily lives. As if this was normal. As if they were still above ground."
read-host "Press enter to continue"
write-host "The girl stops by the entrance of the settlement, where two guards werre standing.
One of the guards looks at her. 'Mira, you're back. It's good you came back in time.'
'Yes.' The girl - Mira, replies shortly.
You notice Mira hand them a document. As the soliders are checking it, 
you realise they probably won't let you in that easily.
Just as you were about to walk away, the soldiers finish checking the document and notice you.
'Who are you? I've never seen you before.'
'They're someone i met while scouting. Probably a newcomer.' Mira says, looking at you briefly.
'Do you have a permit?' The guard asks whie looking at you.
You shake your head.
The guards brows furrow. 'That's weird. Usually, every newcomer gets a permit.'
In the distance, the bell could be heard once more.
'Hold on. Tell me your name, maybe i can find you on the list of newcomers.'
The man looks through the list frantically.
'$name... $name... oh... there you go, i found you.'
The guard lets out a relieved breath. 'I will call Rowan...'
'Who?' You mutter quietly, but the guard doesn't hear you.
'The one responsible for the newcomers.' Mira, who's been standing aside, watching you, says.
'Your name is on the list.' She continues bluntly. 'Maybe i was a little wrong with mt first impression about you.'"
$MiraTrust += 10
write-host "Mira seems to trust you a little more. Her trust: $MiraTrust/100"}

#Meet sera
elseif ($followchoice -eq "2")
{write-host "You watch the girl dissapear into the darkness, the light of her lantern getting dimmer and dimmer..
Eventually, you turn the other way. Perhaps following a stranger wasn't exactly the brightest idea.
You continue walking down the passage.
The more you walk, the more noticeable do the sounds around you become.
With the occassional dripping of water, you also hear... voices.
Voices? Here?
You slow down and looks around.
Someone is here..."
read-host "Press Enter to continue..."
write-host "You slowly follow the source of the voices.
A narrow opening leads deeper into the underground.
You start noticing a faint light coming from afar.
Then, you notice its source. A small cottage on the side of the cavern.
Hesitantly, you approach the small cottage. It's door was opened, so you decide to peek.
Inside, an older woman was sitting beside a table, carefullt wrapping some cloth around someone's arm.
The stone walls of the cottage were full of shelves that were full of glass bottles, hers and books.
'There. That should hold for now'
The injured man smiles gratefully. 'Thank you, Sera.'
'You should be thanking me by actually being more careful next time.'
The woman says with a stern expression.
Just as the man gets up and leaves, she notices you in the doorway.
'Oh hello there.'
She observes your unfamiliar appearance. 'I don't think i've seen you around here before.'"
write-host "You pause and think of what to say.

1. 'I don't know where i am or how i got here. Could you help me?'

2. 'I'm fine. I'm just looking around.'"

$dchoice = ""
while ($dchoice -ne "1" -and $dchoice -ne "2")
 {$dchoice = read-host "What do you choose?"
  if ($dchoice -ne "1" -and $dchoice -ne "2")
   {write-host "Hmm... maybe you should think it over."}}
  
if($dchoice -eq "1")
{write-host "Her expression immediately.
'You don't know where you are?' She asks while beginning to approach you.
'Are you hurt? HAve you been wandering through here alone?'
You stay silent, unsure of how to answer.
'Well, you certainly shouldn't be out here by yourself. Come. I'll takke you somwhere safer.'"}

elseif ($dchoice -eq "2")
{write-host "The woman thinks for a moment.
'I see... well, in my eyes, you look pretty lost while wandering around here.'
She looks around. 'I wouldn't recommend wandering around here alone while not knowing where you're going.'
She gathers her supplies and gets up. 'Did you hear the warning bell? You shouldn't wander around here, especially right now.
I'm heading back to the settlement. If you want, you can accompany me.'"}

write-host "You two begin to walk back in the direction you came from.
Eventually, the woman speaks up. 'You must have a lot of questions. Most newcomers do.'
'What is this place?' You ask.
She stays quiet for a little before replying. 'This place... has existed for longer than most people here can remember...'
She notices the curiosity in your eyes. She stays quiet again, longer this time.
'It's... a rather long story.' She says with a sigh.
'I think you'll be better off hearing it from someone who knows how to tell it properly.'"
read-host "Press Enter to continue..."
write-host "Slowly, the passage begins to widen. The air starts feeling warmer. And you notice something.
Light. Not just one. But hundreds. Hundreds of them shining somwhere in the distance.
You slow down and you look around you. Your eyes widen.
The walls of the cavern had hunnderds of small, wooden houses. 
Giant, narrow bridges stretched between the walls.
The light that you saw from the distance were coming from the houses, as well as from the lanterns hanging from ropes.
If you would narrow your eyes, you would see people.
Actual people. Just going about their daily lives. As if this was normal. As if they were still above ground."
read-host "Press Enter to continue..."
write-host "You follow Sera to the entrance. Two guards were standing there.
Sera smiles at the two guards. They smile back. 'Sera. You're back.'
Their eyes land on you. 'And who's this? I don't think i've seen this person around here before.'
Sera nods, 'Yes, they're a newcomer. $name is their name. You should see if their name is on the list.'
One of the guards quickly leaves and comes back after a few minutes.
'I've checked and their name is indeed on the list. You can wait here, $name, until Rowan comes. 
He will help you get settled in.'
Sera looks at you with a smile. 'Alright, young one, i have to get going. You're always welcome to pay me a visit.
My cottage is right at the end of the settlement.'"
$SeraTrust += 10
write-host "Sera seems to trust you a little more: $SeraTrust\100"}}


#ELIAS

elseif ($pathchoice -eq "2")
  {write-host "
You approach the faint light.
...
You hear voices. As you get closer, you notice a group of people walking.
They all seemed to carry worn out bags on their shoulders.
One of them, a gignger-haired man, looks up at you and smiles.
'Oh! I haven't seen you arounnd. You must be a newcomer.'
You nod.
'Me and my group were just going back to the settlement. If you want, you can come with us so i can show you around.'
You think for a moment. Finally, you met actual life down here. But you still have so many questions.
You could:

1. Accept his offer and come with him.

2. Ask him about where the light was coming from and what is this place."

$dchoice = ""
while ($dchoice -ne "1" -and $dchoice -ne "2")
 {$dchoice = read-host "What do you choose?"
  if ($dchoice -ne "1" -and $dchoice -ne "2")
   {write-host "Hmm... maybe you should think it over."}}

if ($dchoice -eq "1")
 {write-host "The man's face lights up. Perfect! I know everybody fears ending up here, 
that's why i want to make everyone feel welcomed.
He pauses, then says 'By the way, my name is Elias. What's yours.'
You tell him your name.
'Oh, and interesting name. I've never heard anything quite like it before. You must be from really far away.
I wonder how did you even end up in a place like this?' He shakes his head.
'Well, that's none of my buisness. Nice to meet you, $name'
You wonder if you should ask him about this place. You hesiate but ultimately decide not to."
$EliasTrust += 5
write-host "Elias seems to trust you a little more. 
Elias' trust: $EliasTrust/100"
read-host "Press Enter to continue..."
write-host "Suddenly, a bell could be heard ringing from a distance. One time. Then two times. Then three.
Everybody in the group becomes a little uneasy.
Elias turns to you, trying to not appear panicked himself.
'That's... unusual.'
One of the people in the group speaks up. 'You don't think it's happening again, right?'
'I don't know...'Elias stays quiet for a moment. 'Alright, let's pick up the pace and get moving.'
As the group starts moving, you finally get the confidence to ask a question.
'The bell? What does it mean?'
Elias hesitates. 'Around these parts, one toll signifies the end of the working day, 
two tolls mean teh closing of the settlement gates and three tolls signal an emergency.'
The man sighs and says. 'It's been happening more frequently now.' 
Then, quieter, he adds. 'If only the officials would actually taken action. Maybe things would've been different now.'"
read-host "Press Enter to continue..."
write-host "As you continue walking, the passage slowly opens into an enourmous cavern.
Your pace slows down.
There are buildings everywhere. Many are carved directly into the stone walls.
Narrow bridges connect them together and hundreds of laterns illuminate the streets.
In the distance, you see people. A lot of people. Just going on about their daily lives.
Your thoughts are interrupted when the group approaches the gates.
'Elias.' One of the guards calls out to him. 'You're late. Again.'
'We had a slight detour.' Elias' gaze shifts to you.
'And this is...?' The guard questions.
'A newcomer. I found them along the passage.'
The guard looks at you for a moment. 'Another one?'
Elias rolls his eyes. 'Why do you always say that when it's me bringing newcomers?'
The guard quickly changes the subject and looks at you intead. 'Alright, what's your name? I'll see if you're on the list.'
The guard comes back after a few minutes. 'I found you on the list of newcomers. Stay here while Rowan arrives.'
'Rowan is the one responsible for getting newcomers settled in. He's an amazing guy. You'll like him.'
Elias says with a smile before walking away with his group."}

elseif ($dchoice -eq "2")
 {write-host "The man looks around cautiously, then shakess his head.
'This... is not the best place to talk. Let's just... move.'
He starts walking, then looks at you again.
'Come on.' He says before looking back towards the faint light once more, then continuing to walk wih a faster pace."
$EliasTrust -= 5
write-host "Elias is a little suspicious of you. 
Elias' trust: $EliasTrust/100"
read-host "Press Enter to continue..."
write-host "You flollow him and his group. 
As all of you move, the ginger looks at you with a small smile.
'My name is Elias, by the way. I'm the guide around these parts.'
As you and the group walked, three loud tolls of a bell could be heard.
Elias takes a deep breath. 'Perfect. We'll arive just in time.'
'What was that?' You ask.
'Well...' Elias looks around hesitantly.
'Basically, three tolls of a bell means danger, while two tolls just means that the gates are closing, and one toll marks the end of the day.
Most of the time, the danger are either barbaric attacks or other creatures. Luckily, they never manage to invade the settlement itself.
But we still have to be careful, especially when walking around passages like this one.'"
read-host "Press enter to continue..."
write-host "Soon, you begin seeing hundreds of lights up ahead.
As you get closer, teh passage widens and a wide cavern reveals itself.
You see hundreds of houses built into the walls of the cavern. Giant, long bridges were connecting different levels together.
Hundres of small lanterns are illuminating the streets were different people walked, just going about their lives.
You looks around in amazement.
Slowly, the group aproaches the gates, where two guards were standing.
'Elias, you arrived earlier than usual today. Most of the time, you arrive after 10 minutes of the bell tolling,
today, you arrived after 6 minutes.'
Elias sighs, annoyed. 'Don't even start...'
THe guards gaze scans through the group, then stops at you.
'And who's this?' The guard asks.
'A newcomer we found onmy way back.'
'Another one? I thought your job was collecting recources not bringing newcomers here.'
Elias looks at the guard with a dissaproving expression. 'Can't you sound at least somewhat welcoming?'
The guards shakes his head. 'Fine, fine.' He looks back at you.
'Tell me your name, i'll search you on the list of newcomers.'
AFter you tell him your name, the guard leaves and comes back after a few minutes.
'I found you one the list. Stay here while Rowan arrives to help you get settled in.'
Elias gives you a smile. 'Rowan is the one responsible for newcomers. He's a nice guy.'
He says before walking away with his group."}}


write-host "--------------------------------------------------
                          CHAPTER 2
--------------------------------------------------"

write-host "You wait by the settlement's gates.
Soon, a young man approaches you, carrying a small notebook tucked beneath his arm.
He appears to be pretty young, probably still in his teen years.
His expression changes into a welcoming smile once he notices you."

if ($pathchoice -eq "2")
 {write-host "Oh! You must be $name. It seems like Elias brings a newcomer every other day."}

elseif ($followchoice -eq "2") 
{write-host "Oh! You must be $name. I met Sera on the way here and she told me she found you wandering alone."}

elseif ($followchoice -eq "1")
{write-host "Oh! You must be $name. It's unusual for Mira to bring someone back with her."}

write-host "Anyways. Wlcome to Haven!
I'm Rowan and i'm the one responsible with showing newcomers around and getting them settled in.
Before we proceed, i know you probably have a lot of questions. 
Don't miss the chance! You can ask anything you want about the settlement now."

write-host "You think of what you could ask:

1. What exactly is this place?

2. Will i be living here forever?

3. Is there a way out?"

$qchoice = ""
while ($qchoice -ne "1" -and $qchoice -ne "2" -and $qchoice -ne "3")
{$qchoice = read-host "What do you choose?"
 if ($qchoice -ne "1" -and $qchoice -ne "2" -and $qchoice -ne "3")
 {write-host "Hmm... Maybe you should think it over..."}}

if ($qchoice -eq "1")
{write-host "'This place... How do i explain it? It's a place... where people live, and work, just like any other place.
It has shops, publics spaces, all those kinds of stuff people have above.
The only difference, is that it's underground. You're probably here from above, no? Sent here to work?
No? You don't remeber? That's weird...'"}

elseif ($qchoice -eq "2")
{write-host "'Technically, yes? Well... i don't know, maybe you'll move to a different settlement someday.
I heard that some poeple were sent here to work, others were exiled here, others hated living above.
What about you? 
Hm? You don't remember? That's strange.'"}

elseif ($qchoice -eq "3")
{write-host "'A way out? You ask funny questions, my friend.
There is no way out. Everybody who comes to the underground, is trapped here forvever.'
Rowan realises how grim his response sounds.
'Well... so what if there's no way out? I think it's pretty dope to live here in Haven.'"}

write-host "Alright, what are we waiting for? Let's start the tour.

Rowan doesn't begin moving immediately. First, he points to the gates.
'That is the only way in and out of Haven. Most normal folk don't ever walk outside of Haven because it's far too dangerous.
So don't expect to walk out of here easily. There are strict rules about who enters and who doesn't.
Practically the only people that can leave are healers, guards, different resource collectors and some merchants.'"
read-host "Press Enter to continue"
write-host "Rowan leads you deeper into the settlement.
'So, this is the marketplace. This is basically where inhabitants trade food, tools, clothing, materials and so on.'
'Oh hello, Dianne!' He waves at a vendor. 'I hope your sales are going well!'
He then turns to you. 'That's Dianne. She was also a newcomer here 1 year ago. And look how well she settled!'
'ANyways, back to our subject...
Our regional currency, which includes Haven and a few other settlements in the area, are called Cinders.
But don't panic, trading is fairly common too.'

You think of a question:

1. How do i earn Cinders?

2. What are the best shops around here?"

$q2choice = ""
while ($q2choice -ne "1" -and $q2choice -ne "2")
{$q2choice = read-host "What do you choose?"
 if ($q2choice -ne "1" -and $q2choice -ne "2")
 {write-host "Hmm... maybe you should think it over..."}}

if ($q2choice -eq "1")
{write-host "'Well, you earn Cinders by doing errands for different people, selling goods of your own.
I recommend running errands. There are a bunch of poeple looking for help that would be happy to pay you.
If you're ever in search for some errands, make sure to visit the Notice board in the main square.'"}

elseif ($q2choice -eq "2")
{write-host "The best shops? Depends on what you're looking for, really. But there are a few places i recommend.
First, there's Marlow's Supplies. He sells just about anything useful for daily life and his goods are reliable.
Then, there is The root cellar. They sell preserved food, dried mushrooms and other goodies.
You'll thank yourself later for keeping some of their food around."}

Write-Host "You continue walking until you reach a wide corridor full of small, wooden houses.
Some houses had gardens, while others had small balconies.
'This is the residential district. It's where most people live.' Rowan begins.
'Some inhabitants have their own rooms, others share.'
He checks his list. 'You'll be staying in one of the smaller rooms near the eastern corridor.
It's a modest but a pretty nice place. It also has it's own small garden. 
I'll lead you there now, though we will still have a few places to visit after this one.'
Rowan leads you through a quieter section of the district, stopping in front of a modest little house built against a cavern's wall.
'Here we are' He says as he opens the door.
Inside, the room is simple but well kept. Against a wall rests a small bed, covered with a think blanket.
Near the bed, a small, wooden desk sits underneath a lantern.
A small chest stands near the bed, for personal belongings.
Somewhere beyond the walls, you can hear Haven's inhabitants going about their evening.
'Do you like it?' Rowan asks.

You think:
1. Yes
2. No"

$q3choice = ""
while ($q3choice -ne "1" -and $q3choice -ne "2")
 {$q3choice = read-host "What do you choose?"
 if ($q3choice -ne "1" -and $q3choice -ne "2")
 {write-host "Hmm... maybe you should think it over..."}}

if ($q3choice -eq "1")
{write-host "Rowan's face lights up. 'That's great to hear! I'm sure you'll like it in here.'"
$RowanTrust += 5
write-host "Rowan seems to trust you a little more. His trust: $RowanTrust/100"}

elseif ($q3choice -eq "2")
{write-host "Oh... well... I don't know in what kind of houses you lived in before, 
but a little house like this is pretty good for Heaven's standards."
$RowanTrust += 5
write-host "Rowan seems a little displeased. His trust: $RowanTrust/100"}

write-host "Alright! Let's move formard. I still have two more locations to show you.
You start moving again. Rowan leads you all the way to the end of the settlement.
There, a small cabit was located.
'That's the infirmary. A really important place if you want to buy any type of medicine or potions.'"

if ($followchoice -eq "2")
{write-host "Sera is in charge of the infirmary. 
Since you two already met, i think she would be happy to have you pay her a visit one day."}

else {write-host "The one in charge of the infirmary is a healer named Sera.
She's probably one of the busiest people in Haven. 
If you need treatment or just want to buy something, she will be more than happy if you visit."}

write-host "But, i have to mention the fact that she also runs another infirmary outside of Haven, 
so she won't always be available here in the settlement."

read-host "Press Enter to continue"

write-host "Then, Rowan leads you little more to the west of Sera's infirmary. 
A narrow pathway slowly opens up into another large cavern.
'This is the gathering grounds.' He explains. 'Most of Haven's resources ccome from here.'
The cavern is filled with small cultivation spots, where clusteres of glowing mushrooms grow beneath the dim light of the cave.
Nearby, some people sort through baskets and bags of gathered herbs, mushrooms and minerals.
Further ahead, there where a few workstations where people repaired tools, melted metals and organised resources.
'Most of Haven's population works here. They come here to mine, or harvest crops.'
Rowan turns to you. 'Once you settle in, i think you'll come here often. It's a good place to earn Cinders.'"

read-host "Press Enter to continue"

write-host "Rowan leads you back to your house.
'And that concludes the end of the tour. I hope you have a great time here in Haven.
If you have any questions, you can always come by the Administration Hall.'

-------------------------------------------------------------------------
                              END OF DAY 0
-------------------------------------------------------------------------"

#The gameplay loop finalyyyy
while ($day -le 6)
{$actleft = 1
write-host "
-------------------------------------------------------------------
                         Day $day
-------------------------------------------------------------------"
ShowPlayerStats
while ($actleft -gt 0)
{
write-host "Activities remaining: $actleft
What would you like to do?
1. Gather resources (energy - 30, hunger +20, thirst +10, Cinders +15)
2. EXplore the settlement (energy -10, hunger +5, thirst +5)
3. Socialize (energy -15, hunger +5, thirst +5)
4. Rest and eat(energy +20, hunger -20, thirst -15)"

$actchoice = Read-Host "What would you like to do?"

if ($actchoice -eq "1")
{write-host "You spend some time gathering resources."
$energy -= 30
$hunger +=20
$thirst += 10
$Cinders +=15
$actleft--}
elseif ($actchoice -eq "2")
{write-host "You chose to wander through the marketplace today. You met some nice vendors."
$energy -=10
$hunger +=5
$thirst += 5
$actleft--}
elseif ($actchoice -eq "3")
{write-host "You meet your neighbours today. Anna and Reuel. They seemed nice."
$energy -= 15
$hunger +=5
$thirst +=5
$actleft--}
elseif ($actchoice -eq "4")
{write-host "You spend some time resting."
$energy += 20
$hunger -=20
$thirst -= 15
$actleft--}
else 
{ write-host "Hmm... Maybe you should think it over..."}
checkstats
ShowPlayerStats
write-host "-------------------------------------------------------"}

switch ($day)
{ 1 {write-host "Today, you visit Sera. She is really happy to see you.
She introduces you to the shop, then asks if you would be willing to run an errand for her.

Do you accept?
1. Yes (-15 energy, +50 Cinders)
2. No (stats don't change)"
$echoice = ""
while ($echoice -ne "1" -and $echoice -ne "2")
{$echoice = read-host "You choose"
if ($echoice -ne "1" -and $echoice -ne "2")
{write-host "Hmm... Maybe you should think it over..."}}
if ($echoice -eq "1")
{write-host "You accept her offer. You gather herbs for 1 hour. 
Sera was so proud of your work that she offered you a nice, hot meal. Your hunger and thirst are back to normal."
$SeraTrust +=5
$energy -=15
$Cinders += 50
write-host "Sera seems to trust you a little more. Her trust: $SeraTrust/100"}
elseif ($echoice -eq "2")
{write-host "Sera offers you an understanding smile. You leave."
$SeraTrust-=5
write-host "Sera seems to trust you a little less. $SeraTrust/100"}}

2 { if ($pathchoice -eq "2")
{write-host "Today, Elias asks you if you could visit the marketplace with him. You two catch up and he invites you to a meal.
 Do you accept?
 1. Yes (-15 hunger, -15 thirst)
 2. No (stats don't change)"
$e2choice = ""
while ($e2choice -ne "1" -and $e2choice -ne "2")
{$e2choice = read-host "You choose"
if ($e2choice -ne "1" -and $e2choice -ne "2")
{write-host "Hmm... maybe you should think it over..."}}
if ($e2choice -eq "1")
{write-host "You, Elias and a few other people from his group have a nice dinner.
You get to experience Haven's cuisine."
$EliasTrust+=7
write-host "Elias seems to trust you a little more. His trust:$EliasTrust/100"
$hunger -=15
$thirst -=15
checkstats
ShowPlayerStats}
elseif ($e2choice -eq "2")
{write-host "You refuse politely and head home."
$EliasTrust-=5
write-host "Elias seems to trust you a little less. His trust: $EliasTrust/100"}}
else {write-host "Today, you meet a nice guy. He introduces himself as Elias, a guide.
He happilly shows you around Haven when he hears you are new."}}
3 {write-host "Today, you decided to investigate the strange tunnel near your house."
if ($followchoice -eq "1")
{write-host "You meet Mira, who was also scouting the area."
write-host "What do you decide to do?
1. Ask her about the tunnel
2. Continue exploring alone"
$e3choice = ""
while($e3choice -ne "1" -and $e3choice -ne "2")
{$e3choice = read-host "You choose"
If($e3choice -ne "1" -and $e3choice -ne "2")
{write-host "Hmmm... Maybe you should think it over."}}
if($e3choice -eq "1")
{write-host "Mira relunctantly agrees to tell you, because she remembers you from a few days before. 
You two talk for a while."
$MiraTrust +=5
write-host "Mira seems to trust you a little more. Her trust: $miraTrust/100"}
if ($e3choice -eq "2")
{write-host "You necide to wander trough the tunnel alone. You hear some noises and leave soon."}}
else {write-host "You meet a girl who was also scouting the area.
What do you decide?
1. Ask her what was she doing here
2. Continue exploring alone."
$e3choice = ""
while($e3choice -ne "1" -and $e3choice -ne "2")
{$e3choice = read-host "You choose"
If($e3choice -ne "1" -and $e3choice -ne "2")
{write-host "Hmmm... Maybe you should think it over."}}
if($e3choice -eq "1")
{write-host "The girl relunctantly introduces herself, after you tell her you're new here. Her name is Mira. 
You two talk for a while."
$MiraTrust +=5
write-host "Mira seems to trust you a little more. Her trust: $miraTrust/100"}
if ($e3choice -eq "2")
{write-host "You necide to wander trough the tunnel alone. You hear some noises and leave soon."}}}
4 {write-host "Today, nothing special happened."}
5 {write-host "Today, nothing special happened."}}

write-host "The day is over. You return home to get some rest."
$energy +=30
$hunger -=15
$thirst -=15

checkstats
ShowPlayerStats
if ($day -eq 6)
{write-host "You recieved a weird letter today. You decide you will have to investigate."}
write-host "You fall asleep."
$day++
}
