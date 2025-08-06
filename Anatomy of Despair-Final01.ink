-> START_MENU
// =========================================================================
// == VARIABLE & STATE DEFINITIONS
// =========================================================================

// -- Financial State --
VAR cash_on_hand = 0.00
CONST TUITION_GOAL = "300 000"

// -- Inventory Flags --
VAR has_stamp = false
VAR has_forms = false
VAR has_weed = false
VAR has_the_wasp = 0 // 0=none, 1=sleeve, 2=pin, 3=full

// -- Key Story Progression Flags --
VAR intro_complete = false
VAR tuition_deadline_known = false
VAR uni_dumpsters_searched = false
VAR monologue_dumpster_played = false
VAR anna_interaction_complete = false // Gates the end of Act 1
VAR oleg_confrontation_done = false
VAR zinaida_helped = false
VAR weed_sold_to_cop = false

// -- Scene-Specific State --
VAR tried_turnstile_1 = false
VAR tried_turnstile_2 = false
VAR tried_turnstile_3 = false
VAR fruitless_searches = 0
VAR drunk_looted = false
VAR searched_bricks = false
VAR searched_windows = false
VAR weed_discovered = false
VAR asked_zinaida_hospital = false
VAR heard_zinaida_story = false
VAR misha_confronted = false
VAR newsstand_read = false
VAR anna_number_obtained = false
VAR angry_lady_seen = false
VAR valera_interacted_home = false

// -- Loot Tracking for University Dumpsters --
VAR uni_bottles_looted = 0
VAR uni_paper_A_looted = 0
VAR uni_paper_B_looted = 0
VAR uni_paper_C_looted = 0
VAR uni_special_loot_found = false


CONST ANNA_CUT = 0.025
CONST VALERA_CUT = 0.015
CONST ALYOSHA_CUT = 0.10 // 10% as per the screenplay



// =========================================================================
// == SURGERIES - MINIGAME MODULE
// =========================================================================
// This file is a self-contained module for the organ harvesting sequences.
// It's designed to be called as a tunnel from the main story script.


// === GLOBAL VARIABLES (Assumed from main script) ===
VAR promised_pay = 0.00
VAR has_annas_memento = false
VAR has_valeras_memento = false
VAR has_alyoshas_memento = false


// === MODULE-SPECIFIC VARIABLES ===
VAR integrity_score = 100
VAR time_taken = 0
VAR final_pay = 0.0

// === CONSTANTS FOR SCORING ===
// REVISED LOGIC: The BASE_PAY is what Pavel earns *before* penalties.
CONST ANNA_BASE_PAY = 50000
CONST VALERA_BASE_PAY = 70000
CONST ALYOSHA_BASE_PAY = 150000
CONST INTEGRITY_PENALTY = 10 
CONST TIME_PENALTY_MODIFIER = 1000 // Re-balanced for higher base pay

// =========================================================================
// == VARIABLE & STATE DEFINITIONS ACT 3
// =========================================================================

// Placeholder to determine Oleg's dialogue.
VAR alyosha_surgery_quality = "good" // Can be "good" or "bad"

VAR beat_guard_count = 0
CONST BEAT_GUARD_TARGET = 5

VAR run_clicks = 0
CONST RUN_TARGET = 8

VAR gun_safe_hits = 0
CONST GUN_SAFE_TARGET = 3

VAR cops_shot = 0
CONST COPS_TOTAL = 10 // Vladimir + Lena + 8 others

// -- Helper Functions --
=== function round(x) ===
// This function is now correctly isolated and will not interfere with the story flow.
~ return FLOOR(x * 100) / 100.0


// =========================================================================
// == STORY KNOTS START HERE
// =========================================================================

=== START_MENU ===

<h1>ANATOMY OF DESPAIR

<h2><i>Written by Danila Trofimov & Laurenz Adami

* [<h3>START GAME] -> Scene_01

// =========================================================================
// == SCENE 01: THE BUS (NOVEMBER 30)
// =========================================================================
=== Scene_01 ===
* <b>INT. FREEZE FRAME BUS - POLAR MORNING (NOVEMBER 30)</b>
-> Scene_01_Intro

=== Scene_01_Intro ===
The city of Norilsk is a concrete beast hibernating under a perpetual twilight. A young man's coarse voice sounds like a corrupted audiotape off-screen.

PAVEL MERZLIAKOV (V.O.): Ever felt the cage door click before you even saw the bars? Today is Night 1 of the Polar Dark. Forty-five sunsets on furlough, forty-five dawns on strike. The city’s already chewing through its last memory of colour.

* [Fly CAMERA into the bus] -> Bus_Driver

=== Bus_Driver ===
A lit CIGARETTE tumbles in FROZEN TIME from the BUS DRIVER'S lips. His face is contorted in a silent yell at a car that has just cut him off.

PAVEL MERZLIAKOV (V.O.): The driver, all attitude and ulcers, keeps one eye on potholes, one eye on the alimony ledger he’ll never clear. Every blast of his horn sounds like a tax notice.

* [Pull CAMERA out of the driver's cockpit] -> Bus_Drunk

=== Bus_Drunk ===
The camera pulls out and finds a THINLY-CLAD DRUNK on the floor, cheap vodka spilling onto him.

PAVEL MERZLIAKOV (V.O.): Be carefull not to trip over the drunk on the floor. Cheap vodka — Ĵ70 a litre—drowns whatever name he used to answer to.

* [Tilt CAMERA up] -> Bus_Drone_Kid

=== Bus_Drone_Kid ===
A handmade plastic drone hovers, filming the DRUNK.

PAVEL MERZLIAKOV (V.O.): The kid filming him with a plywood drone calls it physics homework;

* [Follow the drone's arc] -> Bus_Granny

=== Bus_Granny ===
The camera reveals an ELDERLY WOMAN, her cane poised to strike the drone.

PAVEL MERZLIAKOV (V.O.): The granny swinging her cane calls it blasphemy. God forbid the younger generation even dares to stand out.

* [Pan past the woman] -> Bus_Veterans

=== Bus_Veterans ===
Two men are brawling near the exit. One, OLEG, has a fresh scratch across his face.

PAVEL MERZLIAKOV (V.O.): Two veterans wrestle by the exit. Their medals clink like loose change—payment in advance for the next act of violence.

* [Look further down the bus] -> Bus_Gamers

=== Bus_Gamers ===
Two teenagers are absorbed in a Contra-like game on a DENDY JUNIOR hooked to a CRT TV, oblivious.

PAVEL MERZLIAKOV (V.O.): A pair of gamers two rows back would rather slay pixel monsters than notice the flesh-and-blood ones three metres away.

* [Scan the other passengers] -> Bus_Tattoo

=== Bus_Tattoo ===
A woman uses a handmade gun to give a man a patriotic tattoo on his back.

PAVEL MERZLIAKOV (V.O.): A woman needles frost-blue ink into a shivering spine. Patriotism sold by the centimetre.

* [Glance towards the back] -> Bus_Cop

=== Bus_Cop ===
In the rear, a POLICEWOMAN is frozen mid-roll of a joint.

PAVEL MERZLIAKOV (V.O.): Even the cop in the back rolls a joint. When rank slouches, law turns into a foot-stool.

* [Find yourself] -> Bus_Pavel

=== Bus_Pavel ===
The camera finds PAVEL MERZLIAKOV, looking out the window at the grey blur of the city.

PAVEL MERZLIAKOV (V.O.): And me? I’m the sort of nobody the system keeps around to prove it still has teeth. When power sits that close, you learn to make yourself very small, very fast.

* [The bus groans to a halt.]
	~ intro_complete = true
	-> Scene_02_University_Exterior


// =========================================================================
// == SCENE 02: THE UNIVERSITY (NOVEMBER 30)
// =========================================================================
=== Scene_02_University_Exterior ===
<b>EXT. UNIVERSITY BUS STOP - CONTINUOUS</b>

The old bus groans to a halt. The doors hiss, releasing a cloud of stale air into the biting wind. The BUS DRIVER unceremoniously heaves the DRUNK out face-first into the dirty snow.

Pavel steps off, the frigid air a sharp contrast. Other medical students are already ascending the wide, snow-dusted steps towards the university's narrow entrance.

* [Follow the students inside.] -> Scene_03_University_Interior

=== Scene_03_University_Interior ===
<b>INT. UNIVERSITY ENTRANCE HALL - CONTINUOUS</b>

Vast hall. Cold, resonant. 
PAVEL passes a cluttered notice board; a stark 'TUITION DEADLINE' notice glares from the chaos. A few faded MISSING PERSON posters are stapled haphazardly among official notices – faces blurred by time and indifference.
Ahead: three imposing metal turnstiles. Other students glide through, IDs flashing green with an indifferent click. A uniformed GUARD watches from a worn, shadowed desk, a still silhouette.
-> University_Entrance_Choices

=== University_Entrance_Choices ===
// This loop allows the player to try all turnstiles before proceeding.
* { not tried_turnstile_1 } [Try Turnstile 1]
	~ tried_turnstile_1 = true
	You swipe your student ID. A harsh error buzzes. RED LIGHT.
	-> University_Entrance_Choices
* { not tried_turnstile_2 } [Try Turnstile 2]
	~ tried_turnstile_2 = true
	You try the second one. Same result. RED LIGHT.
	-> University_Entrance_Choices
* { not tried_turnstile_3 } [Try Turnstile 3]
	~ tried_turnstile_3 = true
	The third one is no different. RED LIGHT. It's no use.
	-> University_Entrance_Choices

// This option only appears after all three turnstiles have been tried.
* { tried_turnstile_1 and tried_turnstile_2 and tried_turnstile_3 } [Approach the guard.] -> Guard_Interaction

=== Guard_Interaction ===
Pavel approaches the GUARD, who is lost in the cold glow of his monitor.

PAVEL MERZLIAKOV: Excuse me, my ID seems to...

The GUARD doesn't look up. His hand darts out, finger stabbing aggressively at a memo on the desk.

* [Read the memo.] -> Read_Memo

=== Read_Memo ===
    <b>Dear students,</b>
    
    If your student IDs do not work it means you are late for paying your tuition fees for the next Summer Semester. Your last deadline is December 30th to pay the full semester tuition of <b>Ĵ300 000</b>.
    
    We appreciate your understanding regarding the 169% increase due to the current economic situation.
    
    <b>Yours sincerely,</b>
    
    <b>Central Medical University Administration.</b>
~ tuition_deadline_known = true

* [Step back.] -> University_Aftermath

=== University_Aftermath ===
PAVEL MERZLIAKOV (under his breath): You have to be fucking kidding me...

The vast hall suddenly feels emptier, colder. Pavel turns, retreating from the indifferent institution, back into the biting wind of the street.

PAVEL MERZLIAKOV (to himself): How am I supposed to come up with that much in a month?!

PAVEL MERZLIAKOV: Okay... let's start small.

The first, most obvious place to look for some quick cash is the place that generates the most trash: the university itself.

* [Search the dumpsters behind the University.] -> Scene_04_Uni_Dumpsters


// =========================================================================
// == SCENE 04: UNIVERSITY DUMPSTERS - First Mandatory Action
// =========================================================================
=== Scene_04_Uni_Dumpsters ===
<b>UNIVERSITY BACKYARD</b>

The backyard is a desolate stretch of four overflowing DUMPSTERS. Time to get your hands dirty.

* [Begin scavenging.] -> uni_dumpster_gameplay

=== uni_dumpster_gameplay ===
// This choice is available as long as there is standard loot left.
{ uni_bottles_looted < 7 or uni_paper_C_looted < 6 or uni_paper_B_looted < 3 or uni_paper_A_looted < 2:
    + [Search a dumpster.]
        ~ temp found_item = ""
        ~ temp cash_gain = 0.0
        {
            - uni_bottles_looted < 7 and RANDOM(1,3) == 1:
                ~ uni_bottles_looted += 1
                ~ cash_gain = RANDOM(25, 75) / 100.0
                ~ found_item = "an empty bottle"
            - uni_paper_C_looted < 6 and RANDOM(1,3) == 1:
                ~ uni_paper_C_looted += 1
                ~ cash_gain = 0.25
                ~ found_item = "a stack of low-grade paper"
            - uni_paper_B_looted < 3 and RANDOM(1,2) == 1:
                ~ uni_paper_B_looted += 1
                ~ cash_gain = 0.50
                ~ found_item = "a stack of decent paper"
            - uni_paper_A_looted < 2 and RANDOM(1,4) == 1:
                ~ uni_paper_A_looted += 1
                ~ cash_gain = 1.00
                ~ found_item = "a stack of high-grade paper"
            - else:
                ~ cash_gain = 0.00
                ~ found_item = "nothing but worthless trash"
        }
        ~ cash_on_hand += cash_gain
        You dig through the filth and find {found_item}. (+Ĵ{round(cash_gain)}) (Total: Ĵ{round(cash_on_hand)})
        -> uni_dumpster_gameplay
}
// This choice appears when all standard loot is gone, and triggers the next phase.
* { uni_bottles_looted == 7 and uni_paper_C_looted == 6 and uni_paper_B_looted == 3 and uni_paper_A_looted == 2 } [Keep searching.]
    -> dumpster_search_fruitless
	
=== dumpster_search_fruitless ===
    You dig through the filth and find nothing but worthless trash. (+Ĵ0.00) (Total: Ĵ{round(cash_on_hand)})
    ~ fruitless_searches += 1

    { not monologue_dumpster_played:
        ~ monologue_dumpster_played = true
        PAVEL MERZLIAKOV: Damn it, maybe once the finals start there will be kilograms of paper like the last time... (a beat of realisation) Wait, how am I supposed to take finals?
        
        PAVEL MERZLIAKOV: Cross that bridge when I get to it.
    }
    -> dumpster_final_choice
    
=== dumpster_final_choice ===
// This is the final choice hub for the dumpsters after all loot is gone.
+ [Scrabble around for anything missed.]
	You dig through the filth and find nothing but worthless trash. (+Ĵ0.00) (Total: Ĵ{round(cash_on_hand)})
	-> dumpster_final_choice
+ { not uni_special_loot_found } [Search one last, particularly dense bin.]
	-> find_special_loot
+ { uni_special_loot_found } [Explore the city] -> Act_1_Hub
+ [Give up. There's nothing else here.]
	-> dumpster_aftermath
	
=== find_special_loot ===
Buried deep, bundled together, you find a small packet. Inside are five blank [PRESCRIPTION DRUG FORMS] and a [MEDICAL STAMP]. A careless staff member, perhaps. These could be useful.
~ has_stamp = true
~ has_forms = true
~ uni_special_loot_found = true

PAVEL MERZLIAKOV: Better keep these.
-> dumpster_final_choice
	
=== dumpster_aftermath ===
~ uni_dumpsters_searched = true
{ not monologue_dumpster_played:
    ~ monologue_dumpster_played = true
    PAVEL MERZLIAKOV: At this rate... I'll never make it in a month. Maybe there's more to dig up around town.
}
{monologue_dumpster_played} * [Explore the city.] -> Act_1_Hub

// =========================================================================
// == ACT 1 HUB (NOVEMBER 30)
// =========================================================================
=== Act_1_Hub ===
<b>CITY OVERVIEW</b>

The city spreads out before you, a maze of despair and opportunity. Where to go?

<b>Cash on hand: Ĵ{round(cash_on_hand)}</b>
<b>Tuition Goal: Ĵ{round(cash_on_hand)} / Ĵ{TUITION_GOAL}</b>

+ [University District] -> University_District_Hub
+ [The Panel Towers District] -> Panel_Towers_Hub
+ [Medical District] -> Medical_District_Hub
+ [Playground District] -> Playground_Hub
+ [Factory District] -> Factory_Hub
+ { not anna_interaction_complete } [Poverty District] -> Poverty_District_Hub_Locked
+ { anna_interaction_complete } [Poverty District (Home)] -> Poverty_District_Hub

=== Poverty_District_Hub_Locked ===
Pavel thinks to himself: <i>"I can't go home yet. It's too quiet. I need to see if I can scrape something together first."</i>
-> Act_1_Hub

// =========================================================================
// == DISTRICT HUBS & ENCOUNTERS
// =========================================================================

=== University_District_Hub ===
<b>UNIVERSITY DISTRICT</b>
The looming university building casts a long shadow. What's left to check?

+ [Approach the university building.]
    Pointless. The guard isn't going to let you in without the money.
    -> University_District_Hub
+ { not drunk_looted } [Examine the bus stop.] -> Interact_Dead_Drunk
+ { drunk_looted } [The bus stop is deserted.]
	There's nothing more here but a frozen corpse and the biting wind.
	-> University_District_Hub
+ [Check the university dumpsters again.]
    { uni_special_loot_found:
        You've already picked the dumpsters clean. No reason to go back there now.
	    -> University_District_Hub
    - else:
        -> dumpster_final_choice
    }
+ [Return to the city overview.] -> Act_1_Hub

=== Interact_Dead_Drunk ===
Beside the bus stop, a frozen mound of rags and snow is all that remains of the DRUNK from the bus – dead from hypothermia. His body is a pale and rigid blue.
+ [Pry the empty vodka bottle from his icy grip.]
	~ drunk_looted = true
	~ cash_on_hand += 0.25
	The bottle comes free with a sickening crackle of ice. (+Ĵ0.25) (Total: Ĵ{round(cash_on_hand)})
	PAVEL MERZLIAKOV (a grim thought): Every little bit helps, I guess. Another ghost, another bottle.
	-> University_District_Hub
+ [Step away from the body.]
	Best to leave him be.
	-> University_District_Hub

=== Medical_District_Hub ===
<b>MEDICAL DISTRICT</b>

{ not zinaida_helped:
	Pavel walks onto the main street. A decrepit hospital looms on one side, and next to it, a panel block with a neon-lit pharmacy. Just as he approaches, ZINAIDA MIHAILOVNA (70s, stylishly but tastelessly dressed) bursts from the Pharmacy, muttering furiously.
	
	ZINAIDA MIHAILOVNA: Unbelievable! Unbelievable! These... CRETINS!
	+ [Approach her.] -> Zinaida_Interaction_Start
	+ [Ignore her and keep walking.] -> Act_1_Hub
- else:
    You return to the pharmacy. Zinaida is gone. There's nothing more to do here.
    + [Return to the city overview.] -> Act_1_Hub
}

=== Zinaida_Interaction_Start ===
PAVEL MERZLIAKOV: What's wrong?

ZINAIDA MIHAILOVNA: Oh, son! Ever since my lung cancer was "cured"—<i>(she simulates a cough)</i>—this damn cough! Glycodin, all my life, no prescription. Today? *Today* these imbeciles need paper!
-> Zinaida_Dialogue_Hub

=== Zinaida_Dialogue_Hub ===
- (zinaida_options)
* { not asked_zinaida_hospital } [Why don't you go to the hospital for a prescription?]
	~ asked_zinaida_hospital = true
	PAVEL MERZLIAKOV: Why don't you go down the street to the hospital? Get the Glycodin prescription there?
	
	ZINAIDA MIHAILOVNA: The hospital? Here? As soon as I tell them where I *really* got my cancer treatment, they'll send me for a prescription back there! Or worse!
	-> Zinaida_Dialogue_Hub
* { asked_zinaida_hospital and not heard_zinaida_story } [Where did you get the cancer treatment?]
	~ heard_zinaida_story = true
	PAVEL MERZLIAKOV: Where did you get the cancer treatment?

	ZINAIDA MIHAILOVNA: Austria, darling! Oh, when the iron curtain fell, overseas currency were like candy! I could afford the best. Even fell in love with the surgeon who saved me! Such hands... (her face darkens) The cheating bastard! Liked it up the arse, he did! With some filthy migrant, in *our* marital bed! After *I* let him talk me into these... (gestures to her chest) ...silicone honkers! Paid for them himself, the prick, turns out he doesn't even like them! And I... I had nowhere to return but this... this frozen hell.
	-> Zinaida_Dialogue_Hub
* { has_stamp and has_forms } [I'm a medical student. Maybe I can help.] -> Zinaida_Offer_Help
+ { heard_zinaida_story } [I'm sorry to hear that. Good luck.] -> Zinaida_Dismiss

=== Zinaida_Offer_Help ===
PAVEL MERZLIAKOV: I might be able to help. I'm a medical student... just had a pharmacy seminar, actually. I could probably... arrange a Glycodin prescription.
	
ZINAIDA MIHAILOVNA (eyes widen, a flicker of hope): Oh, son, would you? God bless you!
* [Forge the prescription.] -> forge_prescription

=== Zinaida_Dismiss ===
PAVEL MERZLIAKOV: I'm sorry to hear that, Zinaida Mihailovna. Good luck.
You leave the old woman to her troubles.
-> Act_1_Hub

=== forge_prescription ===
~ zinaida_helped = true // Set flag so the scene doesn't repeat
With a knot in his stomach, Pavel forges the prescription. He hands it to Zinaida.
She snatches it, relief washing over her face. She fumbles in her purse, pulls out a crisp Ĵ5,000 bill, and presses it into Pavel's hand.

ZINAIDA MIHAILOVNA: Take it, take it! You're a lifesaver!
* [Refuse]
	PAVEL MERZLIAKOV: No, I can't, that's too much.
	
	ZINAIDA MIHAILOVNA: Nonsense! Take it, I insist! You saved me an eternity with those bureaucratic vultures! It's worth every Ĵuble!
	-> accept_zinaida_money
* [Accept]
	-> accept_zinaida_money

=== accept_zinaida_money ===
~ cash_on_hand += 5000
~ zinaida_helped = true
PAVEL MERZLIAKOV: Fine, I suppose. Thank you.

ZINAIDA MIHAILOVNA: No, dear boy, thank *you*!
She hurries back into the Pharmacy, clutching her prize. Pavel pockets the money. A small weight, a larger unease.
-> Act_1_Hub


=== Panel_Towers_Hub ===
<b>THE PANEL TOWERS DISTRICT</b>

{ not has_weed and not weed_discovered:
	A narrow alleyway opens into a bleak courtyard, hemmed in by depressing, towering panel houses. Grey snow, grey sky. The wind howls between the concrete behemoths, carrying with it a profound sense of desolation.
    + [Search the courtyard.] -> search_panel_towers_loop
    + [Return to the city overview.] -> Act_1_Hub
- else:
    { has_weed:
        You've already found what little this place had to offer.
        + [Return to the city overview.] -> Act_1_Hub
    - else:
        You return to the bleak courtyard. The small package, wrapped in its distinctive blue tape, is still tucked away under the concrete balcony.
        + [Take the package.] -> take_the_weed
        + [Leave it. It's not worth the risk.] -> Act_1_Hub
    }
}

=== search_panel_towers_loop ===
Where to look?
* { not searched_bricks } [Check behind a loose pile of bricks.]
	~ searched_bricks = true
	You check behind a loose pile of bricks near a wired fence. Nothing but ice and dirt.
	-> search_panel_towers_loop
* { not searched_windows } [Scan the grime-streaked windows.]
	~ searched_windows = true
	You scan the windows of the ground floors. Just faded curtains and the occasional flicker of a television screen. Nothing seems out of place.
	-> search_panel_towers_loop
* { searched_bricks and searched_windows } [Look under a low concrete balcony.]
	Your eye catches something. A small, dark shape, wrapped in distinctive blue tape, tucked away in the shadows.
	~ weed_discovered = true
	-> Find_Weed
* [Give up for now.]
	-> Panel_Towers_Hub
	
=== Find_Weed ===
You reach under the balcony and pull out the package. It's about 10 grams of weed, tightly wrapped.
PAVEL MERZLIAKOV (internal): Lucky? Or cursed? What if... someone gets hurt over this?
+ [Take the package. You need it. Survive now, heal others later.] -> take_the_weed
+ [Leave it. It's not worth the risk.] -> Panel_Towers_Hub

=== take_the_weed ===
~ has_weed = true
You shove the package into your pocket.
-> Panel_Towers_Hub

=== Playground_Hub ===
<b>PLAYGROUND DISTRICT</b>
You enter another courtyard where a rusted kids' playground is watched over by a squat office block and a closed Soviet-era newsstand. An old Lada is parked haphazardly, its tires long flat.

+ { not misha_confronted } [Look at the playground itself.] -> Check_Playground
+ { not newsstand_read } [Examine the newsstand.] -> Newsstand_Interaction
+ { newsstand_read } [The newsstand is still closed.] -> Playground_Hub
+ { misha_confronted } [The playground is deserted.] -> Playground_Hub
+ [Return to the city overview.] -> Act_1_Hub

=== Check_Playground ===
MISHA, the drone kid from the bus, sits on a snow-covered bench in the middle of the playground, staring disconsolately at his broken drone.
* [Approach Misha.] -> Misha_Interaction_Start
* [Leave him be.] -> Playground_Hub

=== Misha_Interaction_Start ===
~ misha_confronted = true
MISHA (sniffling): It's busted. I shouldn't have flown it in the bus.
* [Offer a clumsy attempt at sympathy.]
    PAVEL MERZLIAKOV: Tough luck, kid, you really should not have started that thing indoors. You're lucky no-one got hurt...
    -> Misha_Interaction_Response

=== Misha_Interaction_Response ===
MISHA (angrily): I don't need a lecture, creep. You're no better than the righteous old cunt who ruined everything.
* [Ask where he learned to talk like that.]
    PAVEL MERZLIAKOV (taken aback): Wow, where did you learn such words from?
    -> Misha_Interaction_End

=== Misha_Interaction_End ===
MISHA: The fuck do you care, weirdo, get lost!
He storms off, leaving you alone in the quiet playground.
-> Playground_Hub

=== Newsstand_Interaction ===
~ newsstand_read = true
The glass is grimy, the metal shutter firmly closed. Tattered remains of old newspapers are plastered to the side, headlines barely legible through the frost.
<i>"... inflation skyrockets..."</i>
<i>"... another 'Hero of the Special Operation' welcomed home..."</i>
<i>"... crime rates among former combatants a growing concern, officials deny..."</i>
The usual bleak news cycle. Nothing of value here.
-> Playground_Hub

=== Factory_Hub ===
<b>FACTORY DISTRICT</b>
{ not anna_interaction_complete:
    The air in the industrial district tastes of metal and despair. Pavel ducks behind the corner of a building, his presence unnoticed. More MISSING PERSON posters are plastered on the wall, newer and fresher than in other parts of the city.
    
    From his vantage point, he witnesses OLEG, the war vet from the bus, aggressively harassing ANNA, a prostitute looking cold and weary.
    * [Watch from the shadows.] -> Oleg_Anna_Encounter_1
- else:
    You return to the industrial district.
    -> Stoner_Cop_Hub
}

=== Oleg_Anna_Encounter_1 ===
// This is the forced "cutscene" portion of the encounter.
OLEG (voice harsh and loud): This is nowhere near enough!

ANNA: I'm waiting, Oleg! Shifts are ending. There'll be customers...
* [Continue watching.] -> Oleg_Anna_Encounter_2
    
=== Oleg_Anna_Encounter_2 ===
OLEG: Should've been working, not getting strung out on coke all week! This is shit!
Oleg backhands Anna across the face. A sharp, ugly sound.
* [Continue watching.] -> Oleg_Anna_Encounter_3
        
=== Oleg_Anna_Encounter_3 ===
ANNA (cowering slightly): I promise... I'll do better next time.
        
OLEG: There won't *be* a next time if you don't step it up. Understand? (he glares at Anna) Do you understand me, bitch?
        
ANNA (small, terrified voice): Yeah, yeah, yeah.
* [Continue watching.] -> Oleg_Anna_Encounter_4
            
=== Oleg_Anna_Encounter_4 ===
Oleg shoves her. She stumbles to the ground. He stalks off, disappearing around a corner.
* [Approach Anna.] -> Anna_Interaction_Start
            
=== Anna_Interaction_Start ===
Pavel approaches Anna as she picks herself up, trying to compose herself with a brittle smile.

* ["Are you okay?"]
    PAVEL MERZLIAKOV: Are you okay?
    
    ANNA: Save it, handsome. Knight in shining armour, showing up *after* the dragon leaves.
    -> Anna_Interaction_1

=== Anna_Interaction_1 ===
* ["Didn't seem like my place to intervene."]
    PAVEL MERZLIAKOV: Didn't seem like my place to intervene.
    
    ANNA: Right. Well, if you want to *actually* help... you looking for business?
    -> Anna_Interaction_2

=== Anna_Interaction_2 ===
* ["No. Can't afford it."]
    PAVEL MERZLIAKOV: No. Can't afford it. Despite how much I enjoy looking at how your earrings match your face.
    
    ANNA (a flicker of something – surprise? amusement?): Trying to sweet-talk me into a discount, teaser?
    -> Anna_Interaction_3
    
=== Anna_Interaction_3 ===
* ["Just an observation."]
    PAVEL MERZLIAKOV: Just an observation. I owe the university Ĵ{TUITION_GOAL}. If I can't afford to eat, then you... you are out of my league.
    
    ANNA: Well, maybe I *want* someone to treat me right for once. For free.
    -> Anna_Interaction_4

=== Anna_Interaction_4 ===
* ["'For free' doesn't seem to be working out with your boss."]
    PAVEL MERZLIAKOV: "For free" doesn't seem to be working out with your boss.
    
    ANNA: Fuck you!
    -> Anna_Interaction_5

=== Anna_Interaction_5 ===
* ["I like how your voice sounds when you try to insult me."]
    PAVEL MERZLIAKOV: I like how your voice sounds when you try to insult me.
    
    ANNA (rolls her eyes, a small tired smile): Here. My number. Name's Anna. If you ever scrape together enough lunch money to afford me, boy. There's more where that came from.
    She gives him a scrap of paper with a number.
    ~ anna_number_obtained = true
    -> Anna_Interaction_6

=== Anna_Interaction_6 ===
* ["(sarcastically) Can't wait."]
    PAVEL MERZLIAKOV (sarcastically): Can't wait.
    
    A FACTORY WORKER exits a nearby plant, heading for a break. Anna sees him.

    ANNA: Gotta run. Actual paying customers.
    She gives Pavel a last look, then heads towards the worker. Pavel is left alone.
    ~ anna_interaction_complete = true
    -> Stoner_Cop_Hub

=== Stoner_Cop_Hub ===
He turns, and there, behind a corner, is the STONER POLICEWOMAN from the bus, leisurely smoking a blunt. She saw everything.
+ [Talk to the policewoman.] -> Stoner_Cop_Interaction
+ [Leave the district.] -> Act_1_Hub

=== Stoner_Cop_Interaction ===
STONER POLICEWOMAN: The fuck are you staring at?
-> Stoner_Cop_Dialogue

=== Stoner_Cop_Dialogue ===
* [You saw all that?] -> Cop_Saw_That
* { has_weed and not weed_sold_to_cop } [Actually, Officer...] -> Cop_Sell_Weed
+ [Nothing. Just leaving.] -> Stoner_Cop_Hub
    
=== Cop_Saw_That ===
PAVEL MERZLIAKOV: You saw all that? The man harassing her earlier?
    
STONER POLICEWOMAN (exhales smoke slowly): Yeah. So?
    
PAVEL MERZLIAKOV: Why didn't you do anything? Women's solidarity, something?
    
STONER POLICEWOMAN: Solidarity? Cute. She's "supporting the domestic economy" one way, I'm supporting it another. Who you gonna tell, lovesick boy?

* [Say nothing.]
    PAVEL MERZLIAKOV: No one.
    
    STONER POLICEWOMAN: Thought so. Now get out of my sight.
    -> Stoner_Cop_Dialogue

=== Cop_Sell_Weed ===
PAVEL MERZLIAKOV: Actually... I might have something you'd be interested in. Supporting the economy, like you said. And I am diligently turning some weed over to an officer. For a fair price, of course. Ĵ10,000.
    
STONER POLICEWOMAN: Your school biology project? Got my own stash waiting, kid. Proper shit.
    
PAVEL MERZLIAKOV: We ride the same bus. I know there's never *enough* support for the domestic economy when it comes to your... hobbies. This has that *distinctive blue tape*. Good stuff.
    
STONER POLICEWOMAN (eyes narrow slightly at the mention of blue tape): Ballsy bastard. Ĵ6,000.
* [Haggle for more: "Ĵ8,000. It's some 'proper shit'."]
    -> Cop_Exchange(8000)
* [Accept the Ĵ6,000.]
    -> Cop_Exchange(6000)

=== Cop_Exchange(amount) ===
PAVEL MERZLIAKOV: Money first.
    
STONER POLICEWOMAN: You're not as gullible as you look. Fine, there. (reluctantly hands over the cash) Now, the goods.
~ cash_on_hand += amount
~ has_weed = false
~ weed_sold_to_cop = true
Pavel and the POLICEWOMAN exchange. She gives him a final, appraising look before turning away.
-> Stoner_Cop_Hub

=== Poverty_District_Hub ===
<b>POVERTY DISTRICT</b>
You enter a poverty-stricken residential neighbourhood. At an intersection, a dilapidated wooden house lists precariously. Further down, you can see the grim outline of your own apartment building.
+ {not angry_lady_seen} [Investigate the shouting from the courtyard.] -> Angry_Lady_Scene
+ {angry_lady_seen} [The dilapidated house is quiet now.] -> Poverty_District_Hub
+ [Head towards your apartment building.] -> Home_Approach

=== Angry_Lady_Scene ===
~ angry_lady_seen = true
You step into the courtyard behind the ruined house. The ANGRY ELDERLY WOMAN from the bus is there, brandishing her cane at a nervous-looking LAWYER.

ANGRY ELDERLY WOMAN: MY HOUSE! This is MY HOUSE! I ain't selling, you vulture!

LAWYER: But Madam, we're offering enough for you to move to far superior conditions! A modern apartment...

The ANGRY ELDERLY WOMAN hits the lawyer sharply on the knee with her cane. He yelps.

ANGRY ELDERLY WOMAN: Shove your conditions where the sun don't shine!

She storms into her ruined house. The Lawyer limps away, muttering. Pavel sighs. The city chews everyone up.
+ [Continue.] -> Poverty_District_Hub

=== Home_Approach ===
You head towards your apartment building – a grim, graffitied wooden home. As you approach, you notice a dark, heavy UAZ parked across the street, engine off, two indistinct figures inside, seemingly watching your building. A prickle of unease. You quicken your pace.
+ [Check the dumpsters behind the building.] -> Valera_Interaction_Home
+ [Go to the front entrance.] -> Oleg_Confrontation

=== Valera_Interaction_Home ===
~ valera_interacted_home = true
You walk behind your house to the dumpster area, perhaps hoping for a last few scraps. You find VALERA already there, sifting through the bins.

VALERA (Looks up, a faint, knowing smile): Evening, student. Slim pickings tonight. The good lords of refuse haven't been generous.
* [Respond.] -> Valera_Dialogue_1

=== Valera_Dialogue_1 ===
PAVEL MERZLIAKOV (Forces a slight smile back): Evening, Valera. Just… hoping for a miracle, I guess. Same as you.

VALERA: Miracles are in short supply. More shadows than miracles these days. (His smile fades. He nods subtly down the alley, towards where the dark car is) Speaking of shadows… that black UAZ. Parked over there earlier. Couple of hard faces inside. Not admiring the architecture.
* [Ask about them.] -> Valera_Dialogue_2

=== Valera_Dialogue_2 ===
PAVEL MERZLIAKOV (A flicker of unease): You think they were… police?

VALERA (Scoffs quietly): You don't need to be police to have the sirens on the roof. Nah. Different breed, student. The kind that collect more than taxes. They got that… hungry look. Seen it before. Just… watch your back, eh?
* [Promise to be careful.] -> Valera_Dialogue_3

=== Valera_Dialogue_3 ===
PAVEL MERZLIAKOV: Yeah, you know me, I blend into the background.
Valera goes back to trying to fish something out the Dumpster.
* [Go to the front entrance.] -> Oleg_Confrontation

=== Oleg_Confrontation ===
~ oleg_confrontation_done = true
<b>INT. PAVEL’S APARTMENT BUILDING - ENTRANCE AREA</b>

You enter the building and open your mailbox. University letter. You already know its contents.
Before you can take it, a heavy hand grabs your shoulder, slamming you against the cold metal postboxes. OLEG.

OLEG: Well, well. Student Merzliakov. We need to talk.
* [Struggle.] -> Oleg_Dialogue_1

=== Oleg_Dialogue_1 ===
PAVEL MERZLIAKOV: Get off me! I don't know you!

OLEG slams you again, harder. He leans in, his breath stinking of cheap cigarettes and something metallic.

OLEG: Don't play dumb. I know *you*. Where you live. (a beat, his eyes scan your worn clothes) University bitching about money, right? Squalor like this... you're drowning, student.
* [What do you want?] -> Oleg_Dialogue_2

=== Oleg_Dialogue_2 ===
PAVEL MERZLIAKOV: What do you want?

OLEG: I want... a specialist. Heard you got talent. Medical talent. Had a... staffing issue. Earlier. Position just opened up. For someone good with their hands. Knows how to be quiet. Point is, you've got skills I need. Medical skills. And I'm prepared to help you with your... tuition problem. In return for certain services.
* [What kind of services?] -> Oleg_Dialogue_3

=== Oleg_Dialogue_3 ===
PAVEL MERZLIAKOV: What do you need my medical skills for?

OLEG: You'll learn soon enough.
* [Refuse.] -> Oleg_Dialogue_4

=== Oleg_Dialogue_4 ===
PAVEL MERZLIAKOV: No deal, I need to know what I am signing up for.

OLEG's eyes narrow. The predatory calm vanishes, replaced by a flash of brutal anger. He grabs you by the throat, pressing you hard against the mailboxes.

OLEG (hissing): What did I say? Shut the fuck up. You think I'm stupid, student? You think I don't see what you're up to?
{ zinaida_helped:
    Playing street doctor with old grannies, are we? Poaching my potential earners, you little shit? Cutting into *my* business?
}
{ weed_sold_to_cop:
    And that blue-taped weed you hocked? My fucking brand! Respect for fooling that junkie cop bitch, I'll give you that. But you pull that shit in *MY* territory again, I'll skin you alive!
}
And Anna! Don't think I didn't see you sniffing around her, playing the hero soon as my back was turned! Giving her ideas!
His grip tightens on your throat.
OLEG: She's MINE. They're ALL mine. The whores, the drugs, this whole goddamn town!
He slams you against the mailboxes again, for emphasis.
OLEG: And that includes YOU, student! You live here, you breathe here, because *I* allow it!
* [Gasp for air.] -> Oleg_Dialogue_5

=== Oleg_Dialogue_5 ===
He holds you there for a moment, letting the terror sink in. Then, with a final, contemptuous shove, he releases his grip. You gasp for air.

OLEG: So, you have a choice, kid. The easy way... or the hard way. Which, for you, will be very, very short. I know where you live. I know you're desperate. People disappear in this city every day. No one even blinks.
He watches you for a moment, sees the fear. He straightens his jacket and heads for the exit.
* [How am I supposed to contact you?!] -> Oleg_Dialogue_6

=== Oleg_Dialogue_6 ===
PAVEL MERZLIAKOV: How am I supposed to contact you? I don't own a cellphone!

OLEG (stops and turns around): That's crazy! But you don't need one, I'll contact you, sit tight. (he stops right in the doorway, smirks and turns around) Oh, I hope you don't mind. Used your kitchen sink upstairs as a urinal. Bathroom looked... busy. Science project?

Oleg exits the building. You slide down the mailboxes, shaken, breathing hard. You slowly look up. On the landing of the stairs above, watching silently, is ALYOSHA - the NEIGHBOR'S KID. He saw everything.

ALYOSHA: Are... are you one of them now, Pasha? Like... like the bad man?
* [Try to answer.] -> Act_1_End

// =========================================================================

// == ACT 1 ENDING & TRANSITION TO ACT 2

// =========================================================================



// Place this at the end of your Act 1 file.



=== Act_1_End ===

Before you can gather your thoughts for an answer, the kid darts away up the stairs.

PAVEL MERZLIAKOV: No, wait. Ah, damn it.

FADE TO BLACK.



* [Begin Act 2: December 2nd] -> Scene_05_Intro_1



// =========================================================================

// == ACT 2 - SCENE 05

// =========================================================================





VAR has_work_gloves = false



VAR has_sandwich = false



// -- Loot Tracking for this scene --

VAR alcove_bottles_looted = 0

VAR alcove_paper_A_looted = 0

VAR alcove_paper_B_looted = 0

VAR alcove_paper_C_looted = 0



VAR grocery_dumpster_bottles = 0

VAR grocery_dumpster_paper_b = 0

VAR grocery_dumpster_paper_c = 0



VAR pharmacy_loot_oxy = 0

VAR pharmacy_loot_diazepam = 0

VAR pharmacy_loot_syringes = 0

VAR pharmacy_loot_lean = 0

VAR pharmacy_loot_zolpidem = 0



// -- Scene-Specific State --

VAR valera_is_homeless_called = false

VAR ocd_tasks_done = 0







// -- New State Variables for this Scene --

VAR valera_dumpster_commentary_played = false

VAR alcove_loot_count = 0

VAR alcove_gloves_offered = false

VAR alcove_wasp_part_found = false


=== Scene_05_Intro_1 ===
<b>EXT. NORILSK OPEN WORLD - POLAR DAY (DECEMBER 2)</b>
<i>[Opens as a walking in-game cinematic]</i>
PAVEL and VALERA walk together, their breath misting in the frigid air. They move through a desolate concrete playground, swings creaking mournfully, towards a main street.
VALERA: ...and so then the new directive comes down, see? 'Increased civic responsibility.' Means they raise the price of bread again so some fat cat in the capital can buy a new dacha. Responsibility. *His*. Not ours.
* [Reply about the 'optimised' heating.] -> Pavel_Replies_Heating



=== Pavel_Replies_Heating ===

PAVEL MERZLIAKOV: Heard they're 'optimising' the heating schedules too. Just in time for the real freeze.

VALERA (scoffs): Optimising us right into an early grave, more like. Ah, what's the use... it's all just noise, isn't it? Same shit, different shovel.

    They reach the edge of the courtyard, preparing to cross the road. As they step onto the street, a dark, imposing UAZ cruises slowly parallel to them.

    Valera subtly clocks it, his previously relaxed demeanor tightening almost imperceptibly. Pavel, already on edge from Oleg's visit, notices Valera's shift and then the UAZ.

VALERA (Voice low, not looking directly at the UAZ): So, Pasha... those wolves from the other night. They circle back yet? Make it clear what particular pound of flesh they're after?

+   [Tell him you've heard nothing.] -> Pavel_Replies_Wolves



=== Pavel_Replies_Wolves ===

PAVEL MERZLIAKOV (Nervously glancing at the UAZ): No. Nothing. Not a word since... then. Been sleeping with one eye open.

    PAVEL and VALERA walk into the courtyard where PAVEL found the weed stash a couple days ago, while the UAZ car disappears on the other side of the building up the main street.

-> Scene_05_Player_Control



=== Scene_05_Player_Control ===

<i>[PLAYER CONTROL]</i>

VALERA: We're here.

+   [Question the location.] -> Pavel_Questions_Location



=== Pavel_Questions_Location ===

PAVEL MERZLIAKOV: Here? Looks like the same pile of frozen shit as everywhere else. Never seen any actual dumpsters in this particular hole.

VALERA (Chuckles, a dry, rasping sound): Means you just don't know where to look, rookie. Or *how* to look. Some treasures hide in plain sight, waiting for a discerning eye. Come, let's test our luck. The usual offerings first.

    Valera expertly pulls aside a loose section of a rusted metal fence, revealing a narrow gap. It’s clear he’s used this entrance before. He gestures for PAVEL to follow.

VALERA: After you, student. Try not to snag your white lab coat on the way in.

+   [Squeeze through the gap.] -> Alcove_Enter



// =========================================================================

// == THE SCAVENGING ALCOVE (LOGIC REBUILT)

// =========================================================================



=== Alcove_Enter ===

* <b>EXT. TALLEST RESIDENTIAL BUILDING BACKYARD - CONTINUOUS</b>

    You squeeze through the gap into a hidden alcove behind a row of industrial bins. It’s relatively sheltered from the wind, and the bins here look less picked over.

    Pavel starts sifting through a bin overflowing with cardboard and packaging. Valera tackles another with practiced efficiency.

-> Scene_05_Alcove_Hub



=== Scene_05_Alcove_Hub ===
What do you search for?

// These choices now lead to specific knots and disappear after use.
+   { not alcove_bottles_looted } [Gather the empty bottles (14).] -> Loot_Bottles
+   { not alcove_paper_A_looted } [Collect the high-grade paper (8).] -> Loot_Paper_A
+   { not alcove_paper_B_looted } [Bundle the decent paper (10).] -> Loot_Paper_B
+   { not alcove_paper_C_looted } [Stuff your sack with low-grade paper (30).] -> Loot_Paper_C

// Sequential story beats appear after all four loot types are collected.
+   { alcove_bottles_looted and alcove_paper_A_looted and alcove_paper_B_looted and alcove_paper_C_looted and not valera_dumpster_commentary_played } [Take a moment to survey your haul.] -> Valera_Monologue
+   { valera_dumpster_commentary_played and not alcove_gloves_offered } [Keep searching while Valera works.] -> Get_Gloves
+   { alcove_gloves_offered and not alcove_wasp_part_found } [Sift through the deeper industrial refuse.] -> Find_Wasp_Part_1
+   { alcove_wasp_part_found } [Gather your haul and gear up for the pharmacy.] -> End_Scene_05_Transition

=== Loot_Bottles ===
~ alcove_bottles_looted = true
You manage to find 14 [EMPTY BOTTLES]. A good haul.
-> Scene_05_Alcove_Hub

=== Loot_Paper_A ===
~ alcove_paper_A_looted = true
You find 8 thick stacks of pristine [PAPER - GRADE A].
-> Scene_05_Alcove_Hub

=== Loot_Paper_B ===
~ alcove_paper_B_looted = true
You pull out 10 bundles of clean [PAPER - GRADE B].
-> Scene_05_Alcove_Hub

=== Loot_Paper_C ===
~ alcove_paper_C_looted = true
There's a massive amount of [PAPER - GRADE C], about 30 stacks worth.
-> Scene_05_Alcove_Hub

=== Valera_Monologue ===
~ valera_dumpster_commentary_played = true
VALERA (Grunts with effort, looking at the collected piles): Hah! What did I tell you, Pasha? This old dog still knows where the good bones are buried! Tuesday morning, after the factory canteen gets its delivery. Prime.
PAVEL MERZLIAKOV (Managing a rare, tired smile): Alright, Valera, you win this round. It's... actually decent. More than I expected from this forgotten corner.
VALERA: It’s all about the patterns, student. The city breathes, even its trash. You learn its rhythms... it feeds you. Most days.
// Force-find for stamp/forms if missed in Act 1.
{ not has_stamp or not has_forms:
    Tucked inside a discarded folder you almost missed, you find a small packet containing blank [PRESCRIPTION DRUG FORMS] and a [MEDICAL STAMP].
    ~ has_stamp = true
    ~ has_forms = true
    PAVEL MERZLIAKOV: Better keep these.
}
-> Scene_05_Alcove_Hub



=== Get_Gloves ===

~ alcove_gloves_offered = true

The earlier tension from the UAZ fades slightly in the focused activity. As you continue to search, Valera unearths a surprisingly intact pair of [WORK GLOVES] from under a pile of rags.

VALERA: Well now, look at this. Almost new. Your delicate medical hands could use these more than my old calluses. Here.

+   [Accept the gloves.] -> Accept_Gloves_Dialogue

+   [Decline.] -> Decline_Gloves_Dialogue



=== Accept_Gloves_Dialogue ===

~ has_work_gloves = true

PAVEL MERZLIAKOV: Thanks, Valera.

VALERA: Still good finds. Keep digging, there's more layers to this onion. The real surprises are always at the bottom.

-> Scene_05_Alcove_Hub



=== Decline_Gloves_Dialogue ===

PAVEL MERZLIAKOV: You keep them. You found them.

VALERA: Suit yourself. Still good finds. Keep digging, there's more layers to this onion. The real surprises are always at the bottom.

-> Scene_05_Alcove_Hub



=== Find_Wasp_Part_1 ===

~ alcove_wasp_part_found = true

You sift through a deeper pile of discarded industrial refuse and frozen packaging, the stuff others gave up on. Your {has_work_gloves:gloved} hand closes around something unexpectedly heavy and metallic, buried deep. It's a short, thick-walled cylinder of dark, oily metal—a [HEAVY STEEL SLEEVE].

You show it to VALERA.

+   [Ask what it is.] -> Pavel_Asks_About_Sleeve



=== Pavel_Asks_About_Sleeve ===

PAVEL MERZLIAKOV: What do you make of this? Feels... solid. Different from the usual junk.

Valera's eyes light up with a sudden, intense excitement. He takes the STEEL SLEEVE, turning it over in his hands.

VALERA: Pasha... my boy... do you know what this could be? (He looks around quickly, lowers his voice) If this fits like I think it does... this is a key, student. Not for a door, but for *opportunity*. We just need... the teeth for the key. A good, hard pin, and something to drive it home.

+   [Ask about its potential.] -> Pavel_Asks_Potential



=== Pavel_Asks_Potential ===

PAVEL MERZLIAKOV: Potential for what? More scrap metal?

VALERA: Potential for the pharmacy dumpster, Pasha. The one behind the big clinic. Locked up tighter than a miser's fist. But with this as a guide... and the right kind of punch...

+   [Dismiss his idea.] -> Pavel_Dismisses



=== Pavel_Dismisses ===

PAVEL MERZLIAKOV: Let's not fantasise. You promised me two more spots for recyclables. This was one.

VALERA: And you'll get your other spot, don't you fret. But first, we gear up. Trust me, what we can get from that pharmacy dumpster will be worth more than a mountain of paper. Besides... (he coughs, a wheezing sound) ...a successful man like me deserves that hot shower you promised, eh? After all this fine work.

-> Scene_05_Alcove_Hub


=== End_Scene_05_Transition ===

Pavel and Valera gather their recyclables. The tension from the UAZ has faded slightly, replaced by the grim focus of your new mission: gearing up for the pharmacy. Valera nods towards the north.

VALERA: Come on. I know a place.

// This now leads to the Lada scene.

// =========================================================================
// == ACT 2 - SCENE 06
// =========================================================================
// This script follows immediately after Scene 05 ends.

// -- New State Variables for this Scene --
VAR grocery_bottles_looted = false
VAR grocery_paper_B_looted = false
VAR grocery_paper_C_looted = false
VAR grocery_lada_found = false
VAR wiggle_count = 0

-> Scene_06_The_Walk

=== Scene_06_The_Walk ===
Pavel and Valera continue their journey north from the alcove. The grey twilight deepens. They pass more peeling MISSING PERSON posters. They end up on UNIVERSITY STREET. At the far end, unmistakable, the black UAZ is parked, engine idle, its dark form like a patient predator. It doesn't move, but its presence is a heavy weight.
* [Point out the UAZ.] -> Pavel_Points_Out_UAZ

=== Pavel_Points_Out_UAZ ===
PAVEL MERZLIAKOV (Voice low, nodding towards the UAZ): Still with us.
VALERA (Doesn't look. Keeps walking purposefully): They got patience. We got needs. Come on.
Valera leads Pavel to the CONVENIENCE GROCERY STORE.
* [Question his destination.] -> Pavel_Questions_Store

=== Pavel_Questions_Store ===
PAVEL MERZLIAKOV: Wait, the grocery store?
VALERA: Yeah, aren't you tired of questioning *my* expertise?
* [Point out the lack of recyclables.] -> Pavel_Questions_Loot

=== Pavel_Questions_Loot ===
PAVEL MERZLIAKOV: You do realise that the store is not going to have much to recycle, just a bunch of rotten food?
VALERA: You never know what you can find. What is it, kid?
* [Admit you're banned from the store.] -> Pavel_Is_Banned

=== Pavel_Is_Banned ===
PAVEL MERZLIAKOV: I am kinda banned from this store because I stole some food off the shelves.
VALERA: Yeah, big deal, the owner's a prick. He also banned me from scouring his dumpsters. You are banned from the inside, I am banned from the outside and we are raiding his dumpsters either way. C'mon, you should be able to squeeze through here.
* [Squeeze through the passage.] -> Scene_06_The_Backyard

// =========================================================================
// == THE GROCERY STORE BACKYARD
// =========================================================================

=== Scene_06_The_Backyard ===
<b>EXT. NORILSK OPEN WORLD - GROCERY STORE BACKYARD - CONTINUOUS</b>
They emerge into a small, filthy backyard, dominated by overflowing bins and a couple of stacks of rotting pallets. It stinks. The ever-present UAZ is not visible from this cramped space, offering a brief, illusory respite from its gaze.
VALERA immediately dives into one of the less revolting dumpsters.
VALERA (Triumphantly fishes out two slightly squashed sandwiches): Aha! Expired only yesterday! Still good, still good! You look like you haven't eaten in days, Pasha. Here.
    He tosses a sandwich to PAVEL. It doesn’t smell fresh. He makes a face. Valera, already munching his own, notices PAVEL’S hesitation.
VALERA: Strength, Pasha. Can't pick gold from shit on an empty stomach. Go on.
* [Eat the dubious sandwich.] -> Eat_Sandwich
* [Refuse the sandwich.] -> Refuse_Sandwich

=== Eat_Sandwich ===
PAVEL reluctantly takes a bite. It tastes as dubious as it smells.
-> After_Sandwich_Decision

=== Refuse_Sandwich ===
PAVEL MERZLIAKOV: I'm not that hungry.
VALERA (Shrugs): More for me then.
-> After_Sandwich_Decision

=== After_Sandwich_Decision ===
VALERA, meanwhile, unearths a half-empty bottle of cheap, clear ALCOHOL.
VALERA: And the perfect digestif! You want some of this fire to cleanse the palate?
* [Refuse the drink.] -> Refuse_Drink

=== Refuse_Drink ===
PAVEL MERZLIAKOV (chewing slowly): No, thanks. I'll pass.
VALERA: Suit yourself. More for the connoisseur. (Takes a good swig) Right, not much else here in terms of gourmet... but sometimes old Grumblespud leaves other... treasures.
-> Scene_06_Grocery_Loop

// =========================================================================
// == THE LADA HEIST
// =========================================================================

=== Scene_06_Grocery_Loop ===
What now?
+   { not grocery_bottles_looted } [Scavenge for bottles.] -> Loot_Grocery_Bottles
+   { not grocery_paper_B_looted } [Scavenge for decent paper.] -> Loot_Grocery_Paper_B
+   { not grocery_paper_C_looted } [Scavenge for low-grade paper.] -> Loot_Grocery_Paper_C
+   { grocery_bottles_looted and grocery_paper_B_looted and grocery_paper_C_looted and not grocery_lada_found } [Examine the owner's Lada tucked in the back.] -> Find_The_Lada

=== Loot_Grocery_Bottles ===
~ grocery_bottles_looted = true
You find 4 empty bottles.
-> Scene_06_Grocery_Loop

=== Loot_Grocery_Paper_B ===
~ grocery_paper_B_looted = true
You pull out a single stack of Grade B paper.
-> Scene_06_Grocery_Loop

=== Loot_Grocery_Paper_C ===
~ grocery_paper_C_looted = true
You find 3 small stacks of Grade C paper.
-> Scene_06_Grocery_Loop

=== Find_The_Lada ===
~ grocery_lada_found = true
* [Point out the car to Valera.] -> Pavel_Points_Out_Lada

=== Pavel_Points_Out_Lada ===
PAVEL MERZLIAKOV: Valera... is that... isn't that Prick's Lada tucked back there? What's it doing in his own backyard dump?
    Valera follows Pavel. A wide, mischievous grin spreads across his face.
VALERA: Well, well, well... what have we here? Speak of the devil and his rust bucket appears! Hidden away like a shameful secret. Smart boy, Pasha, spotting that! I think... I think it's time we collected a small... *service fee* for his rudeness, eh?
* [Ask if he plans to hotwire it.] -> Pavel_Asks_Hotwire

=== Pavel_Asks_Hotwire ===
PAVEL MERZLIAKOV: You're not going to try and hotwire it?
VALERA (Scoffs, fiddling with the hood latch): Please. Joyriding is for amateurs. We're professionals... in the art of creative acquisition. Just need to borrow a few select components. You keep an eye on that passage, kid. Give a shout if you see the owner's ugly mug, alright?
* [Keep watch.] -> Pop_The_Hood

=== Pop_The_Hood ===
With a protesting SQUEAL of rusted metal, the Lada's hood pops open. VALERA props it up and peers into the grimy engine bay.
VALERA (muttering): Damn thing's really wedged in there... Pasha, got those delicate student fingers? See this rod here? I need to lever this bracket, you try and wiggle the rod out. Careful now, don't want to snap it.
* [Help Valera with the engine.] -> Wiggle_QTE

=== Wiggle_QTE ===
// This loop simulates the QTE.
+ { wiggle_count < 3 } [Wiggle the rod.]
    ~ wiggle_count += 1
    {
        - wiggle_count == 1:
            You grip the cold, greasy rod and pull. It barely budges.
        - wiggle_count == 2:
            Valera applies more pressure with his lever. You pull again. There's a grating sound as it moves a few millimeters.
        - wiggle_count == 3:
            One last heave. With a sharp crack, the rod comes free in your hands.
    }
    -> Wiggle_QTE
+ { wiggle_count == 3} [Continue.] -> Extract_The_Pin_Success

=== Extract_The_Pin_Success ===
~ has_the_wasp = 2 // We now have the Sleeve and the Pin/Hammer parts.
You hold the freed [STEEL ROD/BOLT]. This is the Driver Pin.
VALERA: There we go! Good work, student! Teamwork, eh? This will do nicely. Hard as a coffin nail.
    He dives back in.
VALERA: Now, for a bit of... *persuasion*... Aha!
    His hand closes around a heavy, dense [OLD IGNITION COIL]. The Impact Hammer.
VALERA: Perfect for delivering a precise little love tap. And maybe... yes!
    He snags a basic [SCREWDRIVER] from a grimy toolkit.
VALERA: Alright, student. Your contribution now. That steel sleeve you found? Let's have it.
* [Give Valera the HEAVY STEEL SLEEVE.] -> Wasp_Is_Born

=== Wasp_Is_Born ===
~ has_the_wasp = 3 // The Wasp is complete.
PAVEL hands the sleeve to VALERA. He grunts approvingly and lays the three key components out on a wooden crate: the oily STEEL SLEEVE, the grimy STEEL ROD/BOLT (Driver Pin), and the dense OLD IGNITION COIL/HEAVY-DUTY SOCKET (Impact Hammer). The newly acquired SCREWDRIVER lies beside them.
VALERA (A triumphant, conspiratorial grin): Voila! The generosity of fools and their poorly maintained vehicles! Witness, Pasha, the birth of... "The Persuader." Or maybe "The Keyhole Kiss-Goodnight." We'll work on the name.
* [Listen to his explanation.] -> Wasp_Explanation_Short

=== Wasp_Explanation_Short ===
VALERA: This lovely, sturdy bastard here... this is our Guide Sleeve. This old rod... (he slides it into the Guide Sleeve) ...this is our Driver Pin. And this hefty beauty... this is the Impact Hammer. One or two good, solid *WHACKS*... Pop goes the weasel! Simple. Brutal. Effective. Those janky pharmacy locks? They won't know what hit 'em, boy!
    He quickly and discreetly gathers the three components and stows them in his pockets, along with the screwdriver.
VALERA: Right. Our engineering work here is done. Payment for services rendered to Mr. Prick-Owner.
    He takes another swig from his alcohol bottle, then claps PAVEL on the shoulder.
VALERA: One last stop for today before we... ah, retire to your fine bathing facilities and I teach you how to make this little symphony of steel sing. The Pharmacy.
* [Head to the Pharmacy.] -> Scene_07_The_Walk

// =========================================================================
// == ACT 2 - SCENE 07
// =========================================================================
// This script follows immediately after Scene 06 ends.

// -- New State Variables for this Scene --
VAR pharmacy_lock_hits = 0

-> Scene_07_The_Walk

=== Scene_07_The_Walk ===
Pavel and Valera leave the convenience store's grimy backyard. The UAZ is still a dark shape at the end of University Street.
VALERA: That prick Grumblespud... he'll be scratching his head for a week wondering why his Lada coughs like a dying man. Small pleasures, eh?
* [Worry about the consequences.] -> Pavel_Worries

=== Pavel_Worries ===
PAVEL MERZLIAKOV (Still glancing towards the distant UAZ): Just hope those "small pleasures" don't bring bigger troubles. They haven't moved.
VALERA: Let 'em watch. This pharmacy score, though… that’ll be proper. Not just paper and glass. We’re talking actual medicine, maybe even sealed stuff. Gold, if you know who to ask.
* [Ask if he really knows who to ask.] -> Pavel_Asks_Connection

=== Pavel_Asks_Connection ===
PAVEL MERZLIAKOV: And you know who to ask?
VALERA: An old dog learns a few fences. Few back doors. Right, nearly there. This is where it gets tricky. Pharmacy dumpsters are usually better locked. Good thing we came prepared.
* [Approach the pharmacy's backyard.] -> Scene_07_The_Confrontation

=== Scene_07_The_Confrontation ===
<b>EXT. NORILSK OPEN WORLD - PHARMACY BACKYARD - CONTINUOUS</b>
As they approach the rear of the HOSPITAL/PHARMACY complex Valera stops.
VALERA: Here. This one’s for the good stuff, Pasha. You're the expert - anything that looks like actual medicine. Keep it separate.
    They reach a fenced-off area with several large, locked metal dumpsters. From behind one, they hear a frustrated grunt and the distinct sound of metal scraping against metal.
VALERA (Quietly, to PAVEL): Addict. Desperate. Predictable. But a cornered rat can still bite. Let me handle the introductions.
    VALERA steps out calmly. A gaunt TWEAKER spins around, startled, brandishing a bent piece of rebar defensively.
TWEAKER: Fuck off! This is my score! I was here first!
VALERA: Easy, friend, easy. No one's looking to jump your claim. That lock looks stubborn, though. Maybe we can help each other out. We got a... gentler approach. Watch close, Pasha. Time for your first lesson in advanced locksmithing.
* [Watch Valera use "The Wasp".] -> Valera_QTE_1

=== Valera_QTE_1 ===
Valera pulls out the components. He expertly places the Guide Sleeve over the lock.
* [Watch him insert the pin.] -> Valera_QTE_2

=== Valera_QTE_2 ===
He slides the Driver Pin into the sleeve, its tip resting in the keyhole.
* [Watch him strike the lock.] -> Valera_QTE_3

=== Valera_QTE_3 ===
With a few sharp, precise WHACKS with the Impact Hammer, there's a satisfying CRACK and the lock gives way.
VALERA: See? Brains over brawn. Now, there's probably enough in these bins for all of us to find something useful.
-> Scene_07_The_Deal

=== Scene_07_The_Deal ===
The TWEAKER stares at the opened dumpster, then at the tool, his eyes wide with a new kind of hunger.
TWEAKER: You... you opened it! Give me that thing! Or open the rest! Now!
VALERA: Hold on, Speedy. No need for all that. We can make a deal. What is it you're really after, eh?
TWEAKER (Clutching his stomach): Need... need something for the pain. For the shakes. Anything strong...
* [Offer to write a prescription.] -> Pavel_Offers_Script

=== Pavel_Offers_Script ===
PAVEL MERZLIAKOV: I... I could write you a prescription. For something good. From the pharmacy proper, not this filth.
TWEAKER: A script? A real script? For.. for Oxy, or.. or Diazepam?
VALERA: The student here is practically a doctor. You let us have first pick of these bins for, say, ten minutes, no trouble from you. Then he writes you that magic paper. Fair?
TWEAKER: Okay... okay, deal. But make it quick! And make it good!
VALERA (to Pavel): Alright, Pasha. There's another locked one here. Your turn to practice with the "Wasp". Show me you were paying attention.
* [Use "The Wasp" on the second lock.] -> Pavel_QTE_1

=== Pavel_QTE_1 ===
Valera hands you the components of "The Wasp". You approach the second, locked dumpster.
* [Place the Guide Sleeve over the lock.] -> Pavel_QTE_2

=== Pavel_QTE_2 ===
The oily steel sleeve fits snugly over the lock's face.
* [Slide the Driver Pin into the sleeve.] -> Pavel_QTE_3

=== Pavel_QTE_3 ===
The pin rests against the keyhole, ready.
* [Ready the Impact Hammer.] -> Pavel_QTE_Loop

=== Pavel_QTE_Loop ===
+ { pharmacy_lock_hits < 2 } [WHACK the pin with the hammer!]
    ~ pharmacy_lock_hits += 1
    A loud THUD echoes in the alley. The lock groans but holds. The Tweaker watches impatiently.
    -> Pavel_QTE_Loop
+ { pharmacy_lock_hits == 2 } [One more good WHACK!]
    ~ pharmacy_lock_hits += 1
    With a final, sharp CRACK, the lock snaps open.
    -> Scene_07_The_Haul

=== Scene_07_The_Haul ===
The air from the opened dumpsters is acrid with the smell of antiseptics and medical waste.
VALERA: Alright, Pasha, get to it! Your clean sack for the prime stuff. Eyes peeled for anything sealed or still in boxes. I'll handle the rougher bits.
-> pharmacy_scavenging_choices

=== pharmacy_scavenging_choices ===
You begin to scavenge the pharmacy dumpsters.
+ { not pharmacy_loot_oxy } [Search for sealed blister packs.] -> find_oxy
+ { not pharmacy_loot_diazepam } [Search for boxed medicine.] -> find_diazepam
+ { not pharmacy_loot_syringes } [Search for sterile packaging.] -> find_syringes
+ { not pharmacy_loot_lean } [Search for unopened bottles of syrup.] -> find_lean
+ { not pharmacy_loot_zolpidem } [Search for small pill boxes.] -> find_zolpidem
+ { pharmacy_loot_oxy and pharmacy_loot_diazepam and pharmacy_loot_syringes and pharmacy_loot_lean and pharmacy_loot_zolpidem } [You have enough. Time to write the prescription.] -> Settle_The_Debt

=== find_oxy ===
~ pharmacy_loot_oxy = true
You find: [SEALED BLISTER PACKS - OXYCONTIN x2]. High value.
-> pharmacy_scavenging_choices

=== find_diazepam ===
~ pharmacy_loot_diazepam = true
You find: [BOXED DIAZEPAM (VALIUM) x3].
-> pharmacy_scavenging_choices

=== find_syringes ===
~ pharmacy_loot_syringes = true
You find: [STERILE SYRINGES IN PACKAGING x5].
-> pharmacy_scavenging_choices

=== find_lean ===
~ pharmacy_loot_lean = true
You find: [UNOPENED BOTTLE - COUGH SYRUP WITH CODEINE & PROMETHAZINE x1].
-> pharmacy_scavenging_choices

=== find_zolpidem ===
~ pharmacy_loot_zolpidem = true
You find: [SMALL BOX - ZOLPIDEM (AMBIEN) x1].
-> pharmacy_scavenging_choices

=== Settle_The_Debt ===
VALERA: Alright, that's enough for us. Your turn, student. Settle our debt.
* [Place your sack and the medical stamp on a crate to write.] -> The_Betrayal

=== The_Betrayal ===
You pull out your [PRESCRIPTION DRUG FORMS] and the [MEDICAL STAMP], setting them down with your valuable sack of prime loot to get a clean surface to write on.
As you are focused on preparing the prescription, the TWEAKER sees his chance.
With a sudden, desperate lunge, he SNATCHES the [MEDICAL STAMP] and your [SACK OF DRUGS].
~ has_stamp = false
TWEAKER: Thanks for the charity, suckers!
He bolts, scrambling out of the dumpster area and sprinting down the main street.
* [Shout for Valera's help.] -> Pavel_Shouts_Chase

=== Pavel_Shouts_Chase ===
PAVEL MERZLIAKOV: Hey! This little piece of junkie shit! Valera, help me, after him!
// This now leads to the chase scene.

-> Scene_08_The_Chase

// Add this new variable to your declaration block at the top of the file.
VAR chase_clicks = 0

// =========================================================================
// == SCENE 08: THE AFTERMATH
// =========================================================================
// This script follows immediately after Scene 07 ends.

-> Scene_08_The_Chase

=== Scene_08_The_Chase ===
* <b>EXT. NORILSK OPEN WORLD - CONTINUOUS</b>
PAVEL and VALERA give chase. A brief, frantic pursuit through the icy streets.
-> Chase_Loop_QTE

=== Chase_Loop_QTE ===
+ { chase_clicks < 4 } [Run faster! After him!]
    ~ chase_clicks += 1
    {
        - chase_clicks == 1:
            Pavel and Valera sprint after the Tweaker, their boots slipping on the icy pavement.
        - chase_clicks == 2:
            The Tweaker is surprisingly fast, fueled by desperation. He glances back, a manic grin on his face, before ducking around a corner.
        - chase_clicks == 3:
            Valera is already starting to lag, clutching a stitch in his side, but Pavel pushes on, his lungs burning.
        - chase_clicks == 4:
            Pavel rounds the corner just in time to see the Tweaker slip through a closing maintenance gate, disappearing into the industrial fog. He's gone.
    }
    -> Chase_Loop_QTE
+ { chase_clicks == 4 } [Continue.] -> Chase_Failure

=== Chase_Failure ===
VALERA (Still panting, slams a fist against the frozen wall in frustration): Damn him! Gone... slipped away like smoke. That little sewer rat... Your stamp, Pasha, and that whole sack of prime pharmaceuticals... He knew exactly what to grab, the bastard.
* [Stare at where the Tweaker vanished.] -> Pavel_Despairs

=== Pavel_Despairs ===
PAVEL MERZLIAKOV (Also out of breath, defeated): So that's it then. All of that... for nothing. The stamp's gone. How am I supposed to...?
VALERA (Straightens up, his street-hardened pragmatism kicking in. He claps a hand on PAVEL's shoulder): Hey. Not *all* for nothing, student. He didn't get *my* sack, did he? And he sure as hell didn't get this.
    Valera pulls out the three components of [THE PIN-DRIVER]. He presses them firmly into PAVEL’S hands.
VALERA: *You* keep the "Wasp". You earned her. You made her sting today. That skill? That's yours now. That little shit didn't steal *that*.
* [Look at the tool in his hand.] -> Pavel_Responds_Tool

=== Pavel_Responds_Tool ===
PAVEL MERZLIAKOV (Still despondent): A tool... Great. But what about the money, Valera? The stamp... I needed that. And your sack? What's in it? Enough to make a dent?
VALERA: My boy, my sack might not have had those fancy sealed boxes like yours, but it's far from empty. Plenty of... *marketable commodities* for the discerning clientele down at the train station. It'll fetch a decent price. Enough to give us breathing room. Enough to figure out the next step for that tuition of yours. We turn *my* haul into cash. Then we see.
* [Consider his plan.] -> Pavel_Responds_Plan

=== Pavel_Responds_Plan ===
PAVEL MERZLIAKOV (A flicker of something – not hope, but maybe less than total despair): The train station... You think?
VALERA: I *know*, student. Trust an old dog. But first... (He shivers, genuinely now, the adrenaline fading) ...that run got the sweat flowing, and this wind is trying to crawl inside my bones. That shower you promised? Sounding less like a treat and more like a medical necessity, friend. Once I'm not smelling like a week-old corpse, you can take your pick from my sack. Whatever you reckon those classmates of yours will trade their parents' money for. Every Juble counts for your... noble cause, eh? Deal?
* [Agree to the deal.] -> Pavel_Agrees_Deal

=== Pavel_Agrees_Deal ===
PAVEL MERZLIAKOV (Nods slowly, a heavy sigh escaping him): Yeah... deal. Let's go.
* [Return to your apartment with Valera.] -> Scene_09_The_Stairwell

VAR tramadol_sorted = false
VAR alprazolam_sorted = false
VAR phenobarbital_sorted = false
VAR ritalin_sorted = false

// =========================================================================
// == SCENE 09: A STRANGER IN THE HOUSE
// =========================================================================
// This script follows immediately after Scene 08 ends.

-> Scene_09_The_Stairwell

=== Scene_09_The_Stairwell ===
<b>INT. PAVEL'S APARTMENT BUILDING - STAIRWELL - CONTINUOUS</b>
They trudge south towards Pavel's grim, graffitied wooden apartment building. They enter the dim, cold stairwell. ALYOSHA (Neighbor's Kid) is sitting on a lower step, drawing on the grimy wall with a small piece of [BLUE CHALK]. He’s sketching a crude, oversized blue SUN.
As Valera and Pavel ascend the stairs, ALYOSHA looks up, eyes widening slightly as he sees VALERA's dishevelled appearance. He shrinks back a bit, clutching his chalk.
* [Try to reassure Alyosha.] -> Pavel_Reassures_Alyosha

=== Pavel_Reassures_Alyosha ===
PAVEL MERZLIAKOV (forces a strained, overly reassuring smile): Hey, Alyosha. Drawing again? That sun... it's very... blue. (He then gestures awkwardly to Valera) It's okay. This is... Valera. He's a friend.
ALYOSHA (Voice small, looking intently at VALERA, then quickly to PAVEL): Is... is he a bad man, Pasha? Like... like the other one?
* [Lie to the child.] -> Pavel_Lies_To_Alyosha

=== Pavel_Lies_To_Alyosha ===
PAVEL MERZLIAKOV (too quickly, too loudly): No! No, Alyosha, not at all! He's... he's just homeless. He's had a very rough day, see? He just really needs a shower to warm up.
    VALERA visibly stiffens at the word "homeless," shooting PAVEL a brief, sharp look of irritation, but says nothing. ALYOSHA remains silent, his wide, unblinking eyes flicking between PAVEL and VALERA. As PAVEL and VALERA ascend the stairs just out of ALYOSHA's direct hearing...
VALERA (Voice low, dripping with sarcasm): 'Homeless,' really? Is that the official title now? Here I was thinking we were seasoned colleagues and 'urban resource reclamation specialists.' My mistake.
* [Apologize to Valera.] -> Pavel_Apologizes

=== Pavel_Apologizes ===
PAVEL MERZLIAKOV: Sorry, Valera. He's just a kid. I... I panicked. Didn't mean it like that.
VALERA (Grunts, a dismissive sound): Whatever. Just point me to this five-star bathhouse of yours before I freeze solid.
* [Unlock the apartment door.] -> Scene_09_The_Apartment

=== Scene_09_The_Apartment ===
<b>INT. PAVEL'S APARTMENT - CONTINUOUS</b>
Pavel unlocks the door into the cluttered apartment - a messy student hole, botanics in the bathroom, books and papers everywhere.
VALERA (looking around): Cozy. Like a badger's den. But with more... paper. That's the bathroom, then?
* [Confirm and offer a towel.] -> Pavel_Offers_Towel

=== Pavel_Offers_Towel ===
PAVEL MERZLIAKOV: Yeah, bathroom's there. Let me fetch you a towel. Hot water's usually a prayer on a good day.
VALERA: Heh. Haven't prayed in years. Tonight might be the night.
* [Suggest sorting the drugs.] -> Pavel_Suggests_Sort

=== Pavel_Suggests_Sort ===
PAVEL MERZLIAKOV (nodding at the sack Valera is holding): Before you hit the steam room... let's see what treasures you managed to keep from that little rat. I can sort them out, see what's what.
VALERA nods, placing his sack on Pavel's small, cluttered table.
* [Empty the sack and begin sorting.] -> Pill_Sorting_Hub

=== Pill_Sorting_Hub ===
You empty Valera's sack. It's a messy pile of loose pills and crushed boxes. Time to identify them.
+ { not tramadol_sorted } [Separate the loose, white pills.] -> Sort_Tramadol
+ { not alprazolam_sorted } [Examine the partial blister pack.] -> Sort_Alprazolam
+ { not phenobarbital_sorted } [Sift through the crushed box.] -> Sort_Phenobarbital
+ { not ritalin_sorted } [Isolate the small, assorted stimulants.] -> Sort_Ritalin
+ { tramadol_sorted and alprazolam_sorted and phenobarbital_sorted and ritalin_sorted } [Survey the sorted piles.] -> Pill_Sort_Complete

=== Sort_Tramadol ===
~ tramadol_sorted = true
You identify about 30 loose pills as Tramadol, a moderately valuable painkiller.
-> Pill_Sorting_Hub

=== Sort_Alprazolam ===
~ alprazolam_sorted = true
The blister pack has 10 pills of Alprazolam left. Street name: Xanax.
-> Pill_Sorting_Hub

=== Sort_Phenobarbital ===
~ phenobarbital_sorted = true
The crushed box contains Phenobarbital, a sedative. Some pills are intact, some are just powder.
-> Pill_Sorting_Hub

=== Sort_Ritalin ===
~ ritalin_sorted = true
A small handful of pills look like Ritalin knock-offs. Popular with students.
-> Pill_Sorting_Hub

=== Pill_Sort_Complete ===
PAVEL MERZLIAKOV (Holding up a cluster of pills): These Zolpidem... they'll fetch a good price, no doubt. And these... look like some kind of amphetamine. Volkov and his study group will be all over these, especially with exams coming.
VALERA (nods in agreement): Good eye, student. Smart to know your market. Right, you sort out what sells best to your classmates. The rest... that's my department. I'll be heading to the train station later. We split the profits, eh? For the cause. Every Juble helps your noble education fund.
* [Agree to the plan.] -> Pavel_Agrees_Profit_Split

=== Pavel_Agrees_Profit_Split ===
PAVEL MERZLIAKOV: Will do.
VALERA, now in his underwear, holds his street clothes.
VALERA: Right. Where can I stash these rags so they don't fumigate your botanical garden in there?
* [Gesture to a chair.] -> Pavel_Gestures_Chair

=== Pavel_Gestures_Chair ===
PAVEL MERZLIAKOV: Just... over there is fine. On top of your sack.
VALERA places his bundled clothes carefully on top of his SACK OF PILLS on the chair. As he turns, PAVEL notices a distinctive, faded TATTOO on VALERA's upper arm.
* [Ask about the tattoo.] -> Pavel_Asks_Tattoo

=== Pavel_Asks_Tattoo ===
PAVEL MERZLIAKOV: That's a hell of a tattoo, Valera. Don't think I've seen it properly before.
VALERA (Glances at it, a brief, hard shadow in his eyes): This old scratch? Ah... she's a story, alright. Got her up north... Kolyma. Keeps the wolves from biting too deep, or so the legend goes.
* [Ask about Kolyma.] -> Pavel_Asks_Kolyma

=== Pavel_Asks_Kolyma ===
PAVEL MERZLIAKOV: Kolyma? What happened up—?
VALERA (Cuts him off gently but firmly): That's a tale for a much longer night, Pasha, and a bottle stronger than what I've got left in my system. Some memories... best to let them stay frozen in the permafrost, eh? Right then. Wish me luck with your five-star waterworks.
He grabs the towel and heads into the bathroom. The door closes. A second later, the sound of an EXTREMELY LOUD, RATTLING VENTILATION FAN starts, nearly drowning out the sputter and rush of shower water.
VALERA (muffled): Thank you boy! Our prayers have been answered!
-> OCD_Quest_Transition

// =========================================================================
// == SCENE 10: AN UNSCHEDULED PRACTICAL EXAM
// =========================================================================

=== OCD_Quest_Transition ===
PAVEL is left alone. On his desk, an UNOPENED UNIVERSITY LETTER from two days ago lies accusingly. The drone of the fan fills the tense silence.
* [The chaos is overwhelming. He has to bring some order to it.] -> Scene_10_The_Ritual

=== Scene_10_The_Ritual ===
Pavel feels an overwhelming urge to bring some semblance of order to the chaos of his life, starting with his immediate surroundings.
+ { ocd_tasks_done < 3 } [Align the textbooks on the shelf.] -> Align_Textbooks
+ { ocd_tasks_done < 3 } [Organize the medical tools on a tray.] -> Organize_Tools
+ { ocd_tasks_done < 3 } [Smooth out the crumpled University Letter.] -> Smooth_Letter
+ { ocd_tasks_done < 3 } [Neatly stack the loose research papers.] -> Stack_Papers
+ { ocd_tasks_done < 3 } [Wipe a smudge from his desk lamp.] -> Wipe_Lamp
+ { ocd_tasks_done == 3 } [Continue.] -> Oleg_Interrupts

=== Align_Textbooks ===
~ ocd_tasks_done += 1
You meticulously align the spines of your medical textbooks, creating a perfect, straight line. A small, fleeting sense of control.
-> Scene_10_The_Ritual

=== Organize_Tools ===
~ ocd_tasks_done += 1
You carefully arrange your scalpels, forceps, and clamps in neat rows on a metal tray. Each tool in its place.
-> Scene_10_The_Ritual

=== Smooth_Letter ===
~ ocd_tasks_done += 1
You take the letter, smoothing out every crease until it lies flat, and place it precisely on a stack of papers. The bad news, now neat and orderly.
-> Scene_10_The_Ritual

=== Stack_Papers ===
~ ocd_tasks_done += 1
You gather the scattered research notes, tapping them on the desk until the edges are perfectly aligned.
-> Scene_10_The_Ritual

=== Wipe_Lamp ===
~ ocd_tasks_done += 1
Your thumb scrubs at a persistent smudge on the lamp's base until the metal gleams.
-> Scene_10_The_Ritual

=== Oleg_Interrupts ===
Just as you finish your third task, the apartment door OPENS SILENTLY.
<b>INT. PAVEL'S APARTMENT - CONTINUOUS</b>
OLEG steps in, flanked by his TWO THUGS. They move with predatory quiet. Oleg takes in the squalid room, the loud bathroom fan, and Pavel absorbed in his task. A sneer.
OLEG: Still playing with your little books, student? How about some *practice* for a change? And I see you *still* haven't cleaned out that kitchen sink since my last visit. Such charming hospitality.
Pavel spins around, terrified.
* [Confront him.] -> Pavel_Confronts_Oleg

=== Pavel_Confronts_Oleg ===
PAVEL MERZLIAKOV: Oleg! What- what do you want?
The THUGS bring in an INSULATED ICE BOX, dumping it heavily. OLEG smirks.
OLEG: Your first patient. Freshly delivered.
* [Stare at the box, confused.] -> Pavel_Stares_At_Box

=== Pavel_Stares_At_Box ===
PAVEL MERZLIAKOV: (Stares at the box, dread coiling) Patient? What are you talking about?
One THUG roughly flips open the ice box. ANNA'S BODY is visible, eyes blank. Her distinctive EARRINGS glint on her now cold ears.
* [Recoil in horror.] -> Pavel_Recoils_From_Anna

=== Pavel_Recoils_From_Anna ===
PAVEL MERZLIAKOV: (Recoils as if struck, a choked gasp) Anna...! No! You... you monsters!
At that exact moment, the bathroom door opens. VALERA, wrapped in Pavel's threadbare towel, steam still clinging to him, is attempting to dry his hair.
VALERA: (Casually, voice raised over the fan) Pasha, you got a hairdryer in this place? Or am I meant to drip dry like a stray...?
Valera steps further into the room, takes in OLEG, the THUGS, the open ICE BOX with ANNA. He freezes mid-sentence. The casual request dies on his lips. OLEG turns slowly, a cruel, predatory smile for VALERA.
OLEG: Well, well. Look what the cat dragged in. Or rather, what the student is apparently harbouring. Didn't know you ran a bathhouse for bums, Merzliakov. Full service, is it? Happy endings included?
VALERA says nothing, eyes darting between OLEG, ANNA, and PAVEL, assessing the deadly situation.
* [Defend Valera.] -> Pavel_Defends_Valera

=== Pavel_Defends_Valera ===
PAVEL MERZLIAKOV: (Voice trembling but desperate) He's just a friend, Oleg! He doesn't know anything about... about any of this! Let him go!
OLEG: (Chuckles) Oh, but he does *now*, don't you, old man? Saw a bit more than he bargained for from 'Hotel Pavel.' Loose ends... they make me itchy.
* [Plead for Valera's life.] -> Pavel_Pleads

=== Pavel_Pleads ===
PAVEL MERZLIAKOV: (More forcefully, a desperate gamble) Please! He won't say a word. He's nobody to you! I'll... I'll do whatever you ask. Anything. Just... let him walk out of here. Unharmed.
OLEG considers Pavel for a long moment, a calculating glint in his eyes.
OLEG: (To Valera, with utter contempt) Your lucky day, bum. The student here just put his own neck on the line for your worthless ass. Get your stinking rags and evaporate. You saw nothing. You *are* nothing. If I even *catch your scent* again, I'll deliver you to your "friend" in a similar box.
VALERA, without a word, quickly moves past the thugs to his pile of clothes. His eyes meet PAVEL'S briefly – a look of profound gratitude and shared terror. He deftly scoops up his CLOTHES BUNDLE (with his SACK OF PILLS hidden safely within). A THUG yanks the apartment door open. VALERA slips out.
OLEG watches VALERA go. A THUG closes the door. Oleg turns back to PAVEL, his expression now pure, cold business.
-> Scene_10_The_Assignment

=== Scene_10_The_Assignment ===
OLEG: Touching. Your loyalty to... stray animals. Makes you predictable. Now, where were we? Ah, yes. Your assignment.
He tosses an [INSTRUCTION SHEET] and a small, functional [SURGICAL KIT ROLL] onto the ice box lid.
OLEG: The details are on that list – what organs we need, prime condition. Work fast, student. They go bad if you snooze. We'll be back by morning, 0800 sharp, to collect the... product.
* [Protest, broken.] -> Pavel_Protests

=== Pavel_Protests ===
PAVEL MERZLIAKOV: (Looking from Anna's body to Oleg, utterly broken) I... I can't. She was...
OLEG: Not a request. This is your new reality. That tuition isn't going to pay itself. And a good surgeon always follows instructions. Think of it as... an unscheduled practical exam. Pass... or you join her. Or perhaps I pay your 'friend' the bum another little visit.
* [Give in. Ask the logistical question.] -> Pavel_Submits

=== Pavel_Submits ===
PAVEL MERZLIAKOV: (A tiny, choked sound. His protests die, replaced by a numb sort of acceptance) ...What... what am I supposed to do with... with the rest of her?
OLEG: (A truly vile smirk spreads across his face) Her? Oh, the leftovers? I don't care. Keep her company. Have a party. You wanted her 'for free,' didn't you, student? Now's your chance. Or just dump her back in a bin. Your call. Just have my package ready.
    Oleg and his cronies leave. The SLAM of the apartment door echoes. Silence, broken only by the DRONE of the bathroom fan and the DRIP from the kitchen tap.
Pavel stands frozen, alone with the ice box.
* [Face the task. Read the instruction sheet.] -> Read_The_Instructions

=== Read_The_Instructions ===
Hand trembling, he reaches for the sheet.
    <b>[INSTRUCTION SHEET - URGENT PROCUREMENT ORDER №734]</b>
    <b>ITEM:</b> CARDIAC GRAFT, HUMAN - TYPE 1 (PRIME)
    <b>RECIPIENT BLOOD PROFILE:</b> O-NEGATIVE (SOURCE MATCH CONFIRMED)
    <b>PROCUREMENT PROTOCOL:</b> MEDIAN STERNOTOMY (RECOMMENDED).
    <b>HANDLING:</b> IMMEDIATE COOLING POST-EXTRACTION.
    <b>SURGEON'S CUT:</b> 2.5% (TWO POINT FIVE PERCENT) OF FINAL SALE VALUE.
The sheet flutters to the floor.
* [Unroll the surgical kit.] -> The_Breakdown

=== The_Breakdown ===
He picks up the [SURGICAL KIT ROLL]. Unrolls it. Inside: a functional set of Soviet-made surgical tools – a solid SCALPEL, HEMOSTATIC CLAMPS, TISSUE FORCEPS. Basic, but serviceable.
He looks at Anna. Her EARRINGS. The memory of her voice.
A wave of nausea hits him.
* [Stumble to the sink.] -> Nausea_At_Sink

=== Nausea_At_Sink ===
He stumbles to the sink, retching, but nothing comes up. Just dry, body-wracking heaves.
Pavel straightens, his face pale, set in a mask of grim resolve. The student is fading. He has to do this.
* [Return to the ice box.] -> The_Resolve

=== The_Resolve ===
He approaches the ice box. The air in the room grows colder, or maybe it's just him. He opens the lid further. Anna lies still. Serene, almost, if not for the deadness in her eyes.
PAVEL MERZLIAKOV (whispering): I’m sorry, Anna. I… I have to. For the sake of those that can still be saved.
* [Pull on the kitchen gloves.] -> Begin_The_Procedure

=== Begin_The_Procedure ===
He pulls on a pair of yellowed rubber kitchen gloves from under the sink – his only concession to “standard precautions.”
He opens his well-worn textbook. The diagrams inside are clean, clinical, a world away from the reality in front of him.
* [Turn to the chapter on Cardiectomy.] -> ANNA_CH1_Incision

// =========================================================================
// == ANNA'S SURGERY & INTERACTIVE AFTERMATH
// =========================================================================

=== ANNA_CH1_Incision ===
    <b>CHAPTER 1: ACCESS - THE INCISION</b>
    <b>INSTRUCTION:</b> "Median sternotomy. Incise midline, skin to bone. Control blade. Avoid deviation. Precision essential for viability."
    + [Grip the scalpel and follow the sternal midline precisely.] -> ANNA_CH2_Exposure
    + [Take a breath to steady his hand. This has to be perfect.]
        ~ time_taken += 1
        He hesitates for a fraction of a second, the weight of the act pressing down. Then he cuts.
        -> ANNA_CH2_Exposure
    + [Just get it done. The cut is rushed and slightly too deep.]
        ~ integrity_score -= 10
        A tremor of panic. He pushes the blade harder, faster than he should. It bites deep.
        -> ANNA_CH2_Exposure

=== ANNA_CH2_Exposure ===
    <b>CHAPTER 2: THORACIC EXPOSURE</b>
    <b>INSTRUCTION:</b> "Retract sternal halves. Expose thoracic cavity. Avoid pleural damage. Rapid, efficient exposure minimizes contamination risk."
    
    + [Place the retractor and apply firm, even pressure to spread the ribs.]
        // By-the-Book: No penalty.
        With a grunt of effort, he cranks the handle. The chest opens with a series of wet cracks, exposing the cavity.
        -> ANNA_CH3_Pericardiotomy
    + [Worrying about a rib splintering, he works the retractor slowly.]
        // Hesitant/Human: Increases time taken.
        ~ time_taken += 1
        He works slowly, listening to the strain on the bones, trying to avoid any unnecessary damage. It takes longer, but the exposure is clean.
        -> ANNA_CH3_Pericardiotomy
    + [Yank the retractor hard. A sickening *crack* echoes in the room.]
        // Reckless/Panicked: Reduces integrity.
        ~ integrity_score -= INTEGRITY_PENALTY
        Impatience and disgust take over. He forces it. One of the ribs gives way with a sharp, ugly snap. A splinter of bone juts out.
        -> ANNA_CH3_Pericardiotomy

=== ANNA_CH3_Pericardiotomy ===
    <b>CHAPTER 3: PERICARDIOTOMY – EXPOSING THE HEART</b>
    <b>INSTRUCTION:</b> "Incise pericardium longitudinally. Identify and preserve phrenic nerve. Expose myocardium. Maintain focus."
    
    + [Make a clean longitudinal cut in the pericardial sac.]
        // By-the-Book: No penalty.
        The thin membrane of the pericardium parts easily, revealing the still, dark muscle of the heart beneath.
        -> ANNA_CH4_Isolation
    + [He pauses, staring at the still heart. It's Anna's heart. He forces the thought away and continue.]
        // Hesitant/Human: Increases time taken.
        ~ time_taken += 1
        For a moment, it's not a diagram. It's her. He closes his eyes, shakes his head, and makes the cut. Focus. It has to be done.
        -> ANNA_CH4_Isolation
    + [In his haste, the incision is slightly jagged, closer to the nerve than the textbook recommends.]
        // Reckless/Panicked: Reduces integrity.
        ~ integrity_score -= INTEGRITY_PENALTY
        His hand slips. The cut is messy, veering slightly. He thinks he missed the nerve, but it was too close.
        -> ANNA_CH4_Isolation

=== ANNA_CH4_Isolation ===
    <b>CHAPTER 4: GREAT VESSEL ISOLATION & LIGATION</b>
    <b>INSTRUCTION:</b> "Isolate great vessels sequentially: Aorta, Pulmonary Artery, Venae Cavae. Clamp securely. Ligate proximal to clamps. Error risks exsanguination and organ damage."
    
    + [Work methodically, clamping and ligating each vessel in sequence.]
        // By-the-Book: No penalty.
        Aorta. Pulmonary Artery. Venae Cavae. One by one, he follows the diagram, a grim rhythm of clamp, tie, clamp, tie.
        -> ANNA_CH5_Division
    + [Double-check each ligature, making sure the knots are secure.]
        // Hesitant/Human: Increases time taken.
        ~ time_taken += 1
        Paranoia creeps in. What if a knot slips? He spends extra moments testing each one. Time is ticking away, but he can't afford a mistake here.
        -> ANNA_CH5_Division
    + [Rush the process, applying clamps quickly and tying hasty knots.]
        // Reckless/Panicked: Reduces integrity.
        ~ integrity_score -= INTEGRITY_PENALTY
        It's a chaotic mess of metal and flesh. He fumbles with a clamp, dropping it before re-applying. The knots are tight, but ugly.
        -> ANNA_CH5_Division

=== ANNA_CH5_Division ===
    <b>CHAPTER 5: VESSEL DIVISION</b>
    <b>INSTRUCTION:</b> "Divide ligated vessels. Incise cleanly, distal to ligatures. Ensure complete transection. Cardiac detachment imminent."
    
    + [Make clean, decisive cuts on each of the ligated vessels.]
        // By-the-Book: No penalty.
        With a steady hand, he severs the great vessels. The heart is almost free.
        -> ANNA_CH6_Retrieval
    + [Wipe sweat from his brow before making the final cuts.]
        // Hesitant/Human: Increases time taken.
        ~ time_taken += 1
        The room feels hot, suffocating. He pauses, his breath catching in his throat. He wipes his forehead with the back of a gloved hand, smearing it with something he tries not to identify, then continue.
        -> ANNA_CH6_Retrieval
    + [Saw at the vessels impatiently, wanting it to be over.]
        // Reckless/Panicked: Reduces integrity.
        ~ integrity_score -= INTEGRITY_PENALTY
        He doesn't care about clean cuts anymore. He just wants it out. The scalpel tears more than it slices, shredding the vessel ends.
        -> ANNA_CH6_Retrieval
        
=== ANNA_CH6_Retrieval ===
    <b>CHAPTER 6: CARDIAC EXCISION & RETRIEVAL</b>
    <b>INSTRUCTION:</b> "Elevate cardiac apex. Sever remaining posterior attachments and pulmonary veins. Remove organ atraumatically. Place in designated cryo-unit immediately."
    
    + [Gently elevate the heart and sever the final attachments.]
        // By-the-Book: No penalty.
        He cups the heart in his hand. It's heavy. A few final, delicate snips, and it comes free.
        -> Anna_Harvest_Calculation
    + [Hesitate, his hands shaking as he holds the organ.]
        // Hesitant/Human: Increases time taken.
        ~ time_taken += 1
        This was inside her. Beating. He holds it for a moment too long, the terrible weight of it in his palm.
        -> Anna_Harvest_Calculation
    + [Lift the heart out roughly, tearing the last few veins.]
        // Reckless/Panicked: Reduces integrity.
        ~ integrity_score -= INTEGRITY_PENALTY
        He pulls. There's a wet tearing sound as the final connections give way. It's out. It's over.
        -> Anna_Harvest_Calculation

// =========================================================================
// == ANNA'S CALCULATION & OUTCOME
// =========================================================================

=== Anna_Harvest_Calculation ===
    // Calculate the final pay based on performance.
    ~ temp final_value_base = ANNA_BASE_PAY * (integrity_score / 100.0)
    ~ temp penalty_amount = time_taken * TIME_PENALTY_MODIFIER
    ~ final_pay = final_value_base - penalty_amount
    
    // Ensure the value doesn't go below a certain floor (e.g., 20% of base)
    { final_pay < ANNA_BASE_PAY * 0.2:
        ~ final_pay = ANNA_BASE_PAY * 0.2
    }
    
    // Determine Oleg's reaction based on a combined score.
    { integrity_score - (time_taken * 5) >= 75:
        -> Anna_Outcome_Good
    - else:
        { integrity_score - (time_taken * 5) > 40:
            -> Anna_Outcome_Bad
        - else:
            -> Anna_Outcome_Fail
        }
    }

=== Anna_Outcome_Good ===
    The organ is pristine. He places it carefully in the cryo-unit. A grim sense of professional accomplishment settles in his gut, a feeling far more terrifying than failure.
    
    Oleg will be pleased.
    ~ promised_pay += final_pay
    
    * [Continue.] -> Anna_Aftermath

=== Anna_Outcome_Bad ===
    The organ is... usable. But it's bruised, and the vessel ends are shredded from his hasty work. He places it in the cryo-unit, a knot of failure tightening in his stomach.
    
    Oleg might not be pleased, but it will have to do.
    ~ promised_pay += final_pay

    * [Continue.] -> Anna_Aftermath

=== Anna_Outcome_Fail ===
    It's ruined. A tremor in his hand at the wrong moment, a cut too deep. The organ is worthless.
    He stares at the mess he has made, the cold dread of Oleg's fury washing over him. This isn't just a failure. It's a death sentence.
    
    * [He has to try again. He has no choice.]
        ~ integrity_score = 100
        ~ time_taken = 0
        -> ANNA_CH1_Incision

// =========================================================================
// == ANNA'S AFTERMATH SEQUENCE
// =========================================================================

=== Anna_Aftermath ===
    The clean lines of the textbook diagram seem to glitch and bleed into the sickening reality of his apartment.
    Pavel is standing over Anna's violated chest cavity, scalpel still in his gloved hand.
    
    PAVEL MERZLIAKOV: The… the product. Secure the product.
    
    * [Place the insulated organ cooler in the refrigerator.] -> Anna_Aftermath_Memento

=== Anna_Aftermath_Memento ===
    His gaze fixes on Anna's face, her earrings glinting under the dim light. A memory flash: Anna laughing, her head tilted, earrings catching the light.
    
    PAVEL MERZLIAKOV: Evidence… No. Not evidence. A… memento. She… she liked them. Matched her face.
    
    With a precise, slow movement that feels horribly disconnected from his own body, he uses the scalpel to excise one of her ears. His back blocks the view of the act itself, but the soft, wet sound is unmistakable. He drops the gruesome trophy into a dirty jar, sloshing vodka over it. The liquid clouds.
    ~ has_annas_memento = true
    
    * [Continue.] -> Anna_Aftermath_Disposal

=== Anna_Aftermath_Disposal ===
    ANNA (ethereal, distorted whisper): Where are my earrings, handsome?
    
    Pavel flinches, looking around wildly. No one. His gaze snaps back to the ice box with Anna's remains. The sheer weight of the task of disposal hits him.
    
    PAVEL MERZLIAKOV: Oleg said... dump her... The bins... But she's so... heavy. Alyosha... what if he sees?
    
    * [Try to lift the ice box.] -> Anna_Aftermath_Fail_Lift

=== Anna_Aftermath_Fail_Lift ===
    He tries to lift the heavy ice box. It barely budges.
    
    PAVEL MERZLIAKOV (giving up, voice cracking): Can't... fuck, I can't do it alone. Not now. He... Oleg... this is his mess too. He can deal with the... disposal.
    
    * [Give up.] -> Anna_Aftermath_Clean

=== Anna_Aftermath_Clean ===
    He stumbles to the bathroom sink, frantically scrubbing his bloody clothes. The water turns dark red. Flashes of Anna’s eyes, her smile – but distorted, accusatory – appear in the condensation on the mirror.
    
    ANNA (ethereal whisper): You can't wash me away.
    
    PAVEL MERZLIAKOV: I know... I had to... To save...
    
    His voice trails off, the justifications hollow.
    
    * [Collapse onto the bed.] -> Endure_The_Night

=== Endure_The_Night ===
    - (sleep_loop)
    He collapses onto his thin mattress, shivering violently. The ice box is a monstrous silhouette in the dim light. He turns his back to it and tries to fall asleep.
    
    * [Endure. He did this. He faces it.]
        The hum of the fridge containing the heart is a dominant, pulsating throb. Nightmarish flashes assault him: Anna’s eyes, Oleg’s sneer, the university memo, Alyosha’s scared face. Sleep will not come.
        -> sleep_loop
    * {sleep_loop > 1 and sleep_loop < 3} [He turns over, trying to find a position that isn't haunted.]
        His wet clothes, strung across the room, morph into ghostly shapes in the dark.
        ANNA (ethereal whisper): ...empty... so empty now...
        -> sleep_loop
    * {sleep_loop > 2} [He can't. He can't endure this.]
        -> Take_The_Pills
        
=== Take_The_Pills ===
Pavel turns back around, looking at the ice box, then to the pills on the table.
PAVEL MERZLIAKOV: Valera... forgive me.
He reaches for the box of Zolpidem, shoves three pills into his mouth, and swallows hard. He crawls under the sheet, turning his back to the ice box as the room seems to pulse darker.
The world distorts, sounds warp and stretch. The ghostly, translucent form of ANNA materializes beside him on the bed. He finally succumbs to a tormented, pill-induced unconsciousness.
* [Continue.] -> Scene_13_The_Awakening

// =========================================================================
// == SCENE 13: COLLECTION DAY (INTERACTIVE POLISH)
// =========================================================================
=== Scene_13_The_Awakening ===
// This knot now ONLY presents the single, one-time button to start the scene.
+ [<b>INT. PAVEL'S APARTMENT - POLAR MORNING (DECEMBER 3)</b>] -> Reveal_Scene_13

=== Reveal_Scene_13 ===
// After clicking the button, the story comes here.
// It prints the scene heading and description, then offers the next real choice.
<b>INT. PAVEL'S APARTMENT - POLAR MORNING (DECEMBER 3)</b>
The room is a blurred, swimming mess. A sharp voice cuts through the haze.
OLEG (O.S.): Rise and shine, Sleeping Beauty. Collection time.
* [Groan. Try to sit up.] -> Waking_Up_1

=== Waking_Up_1 ===
Pavel groans, and the world lurches violently. Figures move in the periphery, out of focus.
* [Try to focus his eyes.] -> Waking_Up_2

=== Waking_Up_2 ===
He pushes himself up, clutching a thin sheet around his shivering frame. The scene slowly comes into focus. Oleg stands near the table, idly swirling the [SPECIMEN JAR WITH ANNA'S EAR]. Two thugs are silently carrying the ice box with Anna's remains towards the door. A third thug is carefully taking the organ cooler from the refrigerator.
-> Scene_13_The_Accounting

=== Scene_13_The_Accounting ===
OLEG (Inspecting the specimen jar, smirking): You never cease to amaze me, student. This is kinky, even for me. A little keepsake?
* [Ask what time it is.] -> Pavel_Asks_Time

=== Pavel_Asks_Time ===
PAVEL MERZLIAKOV (Voice rough, thick): Wha… what time is it? You’re… early.
OLEG: (Chuckles) Punctuality is the politeness of kings, student. My associate here tells me the package seems… adequately chilled.
Oleg narrows his eyes, as he takes in Pavel's state.
OLEG: Damn, boy. What did you take? My associates require precision, not a trembling junkie. This reflects poorly on your professionalism. And my patience. Check his stash.
The new thug nods and begins to search the table, quickly finding and pocketing Valera's sack of pills.
* [Protest weakly.] -> Pavel_Protests_Stash

=== Pavel_Protests_Stash ===
PAVEL MERZLIAKOV: (A flash of anger) Hey!
OLEG (Waves a dismissive hand): Consider it a... fine. For cleaning up your… emotional distress. Can’t have you OD'ing before you’ve paid off your debt.
Pavel clenches his jaw. The sheet is a poor defense, but a spark of defiance ignites.
* [Stand up and confront him about the money.] -> Pavel_Demands_Pay

=== Pavel_Demands_Pay ===
He stands up, rising taller above Oleg.
PAVEL MERZLIAKOV (Voice shaky but edged): You… you said Ĵ300,000. And a 2.5% cut. What does that even mean? How much is the… "product" worth? When do I see any of this?
OLEG (Raises an eyebrow): Making demands, student? From under your little blankie? Bold. You get paid when *I* get paid. And only if the merchandise is… pristine. As for your cut… let’s just say it’ll take a few more "practical exams".
* [State your terms.] -> Pavel_States_Terms

=== Pavel_States_Terms ===
PAVEL MERZLIAKOV: This… this isn’t what I signed up for. Once I have the Ĵ300,000, we’re done.
OLEG (A short, barking laugh): "Done"? Oh, student. You think you get to decide when you’re done? That’s adorable. You’re a valuable asset now. Assets don’t just walk away.
And speaking of messes… you didn’t dispose of the primary packaging, I see. Disappointing lack of initiative.
* [Argue back. It's his mess.] -> Pavel_Argues_Disposal

=== Pavel_Argues_Disposal ===
PAVEL MERZLIAKOV (Gaining strength): That’s *your* job. The disposal. I’m… I’m just the tool for extraction. You said it yourself – a specialist. Nothing more, nothing less. So, these are my terms too.
Oleg stares at Pavel for a long, unnerving moment.
OLEG: (A slow, dangerous smile) A tool, eh? And tools can be… replaced. Or broken. Don’t get any grand ideas, student. You’re useful. For now. I'll be in touch. And try to look less like a corpse yourself next time. Bad for business.
Oleg and his thugs exit. The door slams shut.
* [Get dressed.] -> Scene_14_Stairwell_Intro

// =========================================================================
// == SCENE 14: THE WITNESS AND THE GHOST
// =========================================================================

VAR anna_call_1 = false
VAR anna_call_2 = false
VAR anna_call_3 = false

-> Scene_14_Stairwell_Intro

=== Scene_14_Stairwell_Intro ===
Pavel, now dressed in his stained clothes from the night before, descends the creaking stairs. ALYOSHA is on the landing below, by his crude [BLUE CHALK SUN]. He looks up as Pavel approaches, his eyes wide with fear and accusation.
ALYOSHA (Voice trembling): You *are* with them. The bad men. Why do adults always lie, Pasha? Valera… he looked scared when he ran out. And... and that box... it smelled really bad when they were carrying it out just now.
Pavel stops, his face paling. He crouches down slightly.
* [Try to lie about the "colleagues".] -> Pavel_Lies_1

=== Pavel_Lies_1 ===
PAVEL MERZLIAKOV (Voice too bright): Bad men? Alyosha, no… Those were just… some old, uh… *colleagues*. Helping me with a… a big clean-out. That box? Ugh, you smelled that too? Just some… really old science experiment stuff. Very, very smelly!
ALYOSHA (Unconvinced): But… Valera was in a towel. And the big one… he hurt you before. At the mailboxes. I saw him choking you.
* [Make up a story about the kettle.] -> Pavel_Lies_2

=== Pavel_Lies_2 ===
PAVEL MERZLIAKOV (Forces a weak laugh): Valera? Oh, he… he suddenly remembered he left his… his kettle on! And Oleg... he just has a very… *firm* way of greeting people. A grown-up handshake. Like a test of strength, see? It means they respect you. It’s all okay, Alyosha. Really. This is just… grown-up stuff.
ALYOSHA (Quietly, looking down): My mom says… she says you’re a good student, Pasha. That you help people.
* [Double down on the manipulation.] -> Pavel_Lies_3

=== Pavel_Lies_3 ===
PAVEL MERZLIAKOV (Voice softer, desperate): I… I try to be, Alyosha. I do. And this… this was me trying to sort out a big problem. So I *can* help people later. It’s… it’s our little secret now, okay? Strong boys, they know how to keep secrets, right?
    Alyosha looks up, his expression unreadable. He doesn't nod. He just looks at Pavel, then slowly turns back to his chalk drawing, adding a small, smudged grey cloud partially obscuring his blue sun.
Pavel straightens up, the forced smile gone.
* [Turn and continue down the stairs.] -> Scene_14_The_City

=== Scene_14_The_City ===
<b>EXT. NORILSK OPEN WORLD - CONTINUOUS</b>
Pavel steps back out into the city. He needs… something. Anything but the silence in his own head.
* [Find a payphone.] -> Scene_14_Payphone_Hub

=== Scene_14_Payphone_Hub ===
He finds a rusted, graffiti-covered TELEPHONE BOOTH, its glass cracked. He fumbles in his pocket for some change.
+   { not anna_call_1 } [Dial Anna's number.] -> Anna_Call_1
+   { anna_call_1 and not anna_call_2 } [Call again. He has to hear it again.] -> Anna_Call_2
+   { anna_call_2 and not anna_call_3 } [Call one last time.] -> Anna_Call_3
+   { anna_call_3 } [Hang up the phone. The line is dead.] -> Anna_Call_End

=== Anna_Call_1 ===
~ anna_call_1 = true
He inserts the coins. The phone rings.
ANNA (V.O., tired, strained recording): "Hey there... you've reached Anna. I'm a little tied up right now, but don't you worry... Leave your name, number, and what kind of... arrangement you're hoping for after the tone..." (BEEP)
Pavel hangs up before the beep fully fades.
-> Scene_14_Payphone_Hub

=== Anna_Call_2 ===
~ anna_call_2 = true
He inserts more coins. This time, the voicemail is glitchy, distorted, cut off mid-word.
ANNA (V.O.): "Hey th—reached Anna. I'm a little tied up—don't you worr—Leave your name—arrang—hoping for—offer is tempt—call you—hear from—" (CRACKLE, CLICK)
The message abruptly cuts off.
-> Scene_14_Payphone_Hub

=== Anna_Call_3 ===
~ anna_call_3 = true
He finds one last coin and inserts it.
AUTOMATED VOICE: The subscriber's device is switched off or is outside the network coverage area.
The line goes dead.
-> Scene_14_Payphone_Hub

=== Anna_Call_End ===
Pavel stares at the receiver, the silence heavy.
* [Review the "job".] ->  Harvest_Results_Screen("ANNA", -> Time_Skip_To_Dec_14)


// === CONSTANTS FOR SCORING ===
// REVISED LOGIC: The BASE_PAY is what Pavel earns *before* penalties.
CONST ANNA_BASE_PAY = 50000
CONST VALERA_BASE_PAY = 70000
CONST ALYOSHA_BASE_PAY = 150000
CONST INTEGRITY_PENALTY = 10 
CONST TIME_PENALTY_MODIFIER = 1000 // Re-balanced for higher base pay

=== Harvest_Results_Screen(victim_name, -> return_to) ===
    ~ temp base_pay_value = 0
    { victim_name == "ANNA":
        ~ base_pay_value = ANNA_BASE_PAY
    - else:
        { victim_name == "VALERA":
            ~ base_pay_value = VALERA_BASE_PAY
        - else:
            ~ base_pay_value = ALYOSHA_BASE_PAY
        }
    }
    <b>BLACK SCREEN - PROCUREMENT RESULTS</b>

    <b>PROCUREMENT:</b> {victim_name} - {victim_name == "ANNA":HEART|{victim_name == "VALERA":LUNGS (BILATERAL)|KIDNEYS (BILATERAL)}}
    <b>BASE PAY:</b> Ĵ{base_pay_value}
    <b>INTEGRITY SCORE:</b> {integrity_score}%
    <b>TIME PENALTY:</b> -{time_taken}
    <b>FINAL PAY (PENDING COLLECTION):</b> Ĵ{round(final_pay)}
    
    <b>TOTAL PENDING COLLECTION:</b> Ĵ{round(promised_pay)}
+ [Continue] -> return_to

=== Time_Skip_To_Dec_14 ===
    // This knot now correctly uses the existing variables from Act 1.
    { zinaida_helped:
        // You helped her with the prescription, so the quest is mandatory.
        -> Scene_15_The_Walk_Mandatory
    - else:
        { asked_zinaida_hospital or heard_zinaida_story:
            // You spoke to her but didn't help, so the quest is optional.
            -> Scene_15_The_Walk_Optional
        - else:
            // You never interacted with her at all, so the quest is skipped.
            -> Skip_Zinaida_Quest
        }
    }

=== Skip_Zinaida_Quest ===
Two weeks pass in a haze of paranoia and guilt. The quiet from Oleg is worse than the threats. Valera has vanished. The city feels like it's holding its breath, waiting for the other shoe to drop.
-> Scene_17_The_Whistle // Skips directly to the next major story beat.

// =========================================================================
// == SCENE 15: ZINAIDA'S PLEA
// =========================================================================

=== Scene_15_The_Walk_Mandatory ===
<b>EXT. NORILSK OPEN WORLD - POLAR DAY (DECEMBER 14)</b>
The city is choked by the POLAR NIGHT. Snow, dirtier now, is piled high in corners. PAVEL MERZLIAKOV, more gaunt and haunted than before, walks the desolate Main Street.
PAVEL MERZLIAKOV (V.O.): Two weeks. Two weeks of this damned twilight. Two weeks since Anna… since Oleg’s last visit. The quiet was worse than the threats. Valera… he’d vanished too. Said he had a plan.
A distant siren draws his attention towards UNIVERSITY STREET.
* [Walk towards University Street.] -> Scene_15_The_Crime_Scene

=== Scene_15_The_Walk_Optional ===
<b>EXT. NORILSK OPEN WORLD - POLAR DAY (DECEMBER 14)</b>
The city is choked by the POLAR NIGHT. Snow, dirtier now, is piled high in corners. PAVEL MERZLIAKOV, more gaunt and haunted than before, walks the desolate Main Street.
PAVEL MERZLIAKOV (V.O.): Two weeks. Two weeks of this damned twilight. Two weeks since Anna… since Oleg’s last visit. The quiet was worse than the threats. Valera… he’d vanished too. Said he had a plan.
A distant siren draws his attention towards UNIVERSITY STREET.
* [Walk towards University Street.] -> Scene_15_The_Crime_Scene
* [Ignore it and walk the other way.] -> Skip_Zinaida_Quest

=== Scene_15_The_Crime_Scene ===
+ [<b>EXT. SHOE REPAIR HUT ON UNIVERSITY STREET - CONTINUOUS</b>] -> Reveal_Crime_Scene

=== Reveal_Crime_Scene ===
<b>EXT. SHOE REPAIR HUT ON UNIVERSITY STREET - CONTINUOUS</b>
A battered LADA PATROL CAR is parked haphazardly. The STONER POLICEWOMAN lazily keeps a small knot of onlookers back. MALE OFFICER VLADIMIR makes a show of examining the ground.
STONER POLICEWOMAN: Alright, citizens, nothing to see here. Just… city maintenance. Keep moving.
Across the street, ZINAIDA MIHAILOVNA stands huddled and nervous, her gaze fixed on the police activity.
* [Approach Zinaida.] -> Scene_15_Zinaidas_Plea

=== Scene_15_Zinaidas_Plea ===
ZINAIDA MIHAILOVNA: (a choked whisper) Pasha! Thank God! "City maintenance"! They lie so easily! Everyone knows someone’s dead back there! Murdered! And I… I think it’s because of me!
* [Ask her to calm down.] -> Pavel_Asks_Zinaida_To_Calm_Down

=== Pavel_Asks_Zinaida_To_Calm_Down ===
PAVEL MERZLIAKOV: Zinaida Mihailovna, calm down. What makes you say that?
ZINAIDA MIHAILOVNA: It’s that snake, Sasha! "Slimy Sasha"! He works for… for that Oleg monster! He conned me, took my divorce money! When I said no more, the threats started! I’m sure that man in the alley was one of Sasha’s!
* [Warn her about Oleg's people.] -> Pavel_Warns_Zinaida

=== Pavel_Warns_Zinaida ===
PAVEL MERZLIAKOV: (A cold dread washes over him) Sasha… Oleg’s man. Zinaida Mihailovna, you can’t get involved with these people.
ZINAIDA MIHAILOVNA: (Tears streaming) But I am involved! Pasha, please! You’re the only one I can ask!
    She produces a crumpled envelope with Ĵ20,000 and a fake credit card.
ZINAIDA MIHAILOVNA: Look, this is almost all I have left. Take it to Sasha. Tell him it’s a final payment. Tell him I have powerful friends now! Please, Pasha! I’ll give you Ĵ5,000. Just deliver it. He’s at the east alleyway tonight. I’m begging you!
* [Try to refuse.] -> Pavel_Refuses_Deal
* {zinaida_helped} [Reluctantly agree.] -> Pavel_Accepts_Deal_Mandatory
* {not zinaida_helped} [Agree to help.] -> Pavel_Accepts_Deal_Optional

=== Pavel_Refuses_Deal ===
PAVEL MERZLIAKOV: (Voice low, filled with grim reluctance) Zinaida Mihailovna… this is incredibly dangerous. This could make everything worse.
ZINAIDA MIHAILOVNA: (Her voice cracking) Worse than waiting for them to kick down my door? Please, son. At least try.
* {zinaida_helped} [Sigh. Give in.] -> Pavel_Accepts_Deal_Mandatory
* {not zinaida_helped} [Agree to try.] -> Pavel_Accepts_Deal_Optional
* {not zinaida_helped} [Refuse firmly.] -> Pavel_Refuses_Firmly

=== Pavel_Refuses_Firmly ===
PAVEL MERZLIAKOV: I'm sorry, Zinaida Mihailovna. I can't. It's too dangerous.
Zinaida gives a small, broken sob and turns away, defeated. You walk away, the weight of another person's despair settling on your shoulders.
-> Skip_Zinaida_Quest

=== Pavel_Accepts_Deal_Mandatory ===
Pavel closes his eyes for a moment, then takes the envelope.
PAVEL MERZLIAKOV: Okay. Okay, I’ll take it to him.
-> Zinaida_Relieved

=== Pavel_Accepts_Deal_Optional ===
Pavel hesitates, then takes the envelope.
PAVEL MERZLIAKOV: Okay. I'll take it. But no promises.
-> Zinaida_Relieved

=== Zinaida_Relieved ===
ZINAIDA MIHAILOVNA: (A sound of relief) Thank you. Oh, God, thank you, Pasha. Just… be so careful.
* [Head to the East Alleyway.] -> Scene_16_The_Meeting

// =========================================================================
// == SCENE 16: ASSET REALLOCATION
// =========================================================================
// This script follows immediately after Scene 15 ends.

-> Scene_16_The_Meeting

=== Scene_16_The_Meeting ===
+ [<b>EXT. EAST ALLEYWAY - LATER</b>] -> Reveal_Sasha_Scene

=== Reveal_Sasha_Scene ===
<b>EXT. EAST ALLEYWAY - LATER</b>
The alleyway is a narrow, garbage-strewn chasm. SLIMY SASHA lounges on an overturned crate near a burning barrel, flanked by two THUGS. Pavel approaches nervously.
* [Announce your reason for being there.] -> Pavel_Announces_Self

=== Pavel_Announces_Self ===
PAVEL MERZLIAKOV: Sasha? I’m here from Zinaida Mihailovna.
SLIMY SASHA: (An oily grin) Well, well. Branching out into collections? Or did the old bird send you to beg?
* [Hold out the envelope.] -> Pavel_Presents_Envelope

=== Pavel_Presents_Envelope ===
Pavel holds out the envelope.
PAVEL MERZLIAKOV: She sent this. She’s terrified. She just wants you to leave her alone.
Sasha takes the envelope, weighing it with contempt.
SLIMY SASHA: (scoffs) "All she has"? Cute. This chump change? This isn't even a good faith deposit.
He tears open the envelope, glances at the cash, and laughs at the fake business card.
SLIMY SASHA: And what’s this? "Vladimir Volkov, Financial Consultant"? My little brother, Dimka, churns these out for idiots. She thought this was her leverage?
* [Accuse him of scamming her.] -> Pavel_Accuses_Sasha

=== Pavel_Accuses_Sasha ===
PAVEL MERZLIAKOV: (Anger rising) Program? You scammed her! She’s just a scared old lady!
SLIMY SASHA: (Feigning innocence) Scammed? We offered her a unique financial opportunity. She just didn't have the vision. We’re merely facilitating asset reallocation. (His smile fades, eyes turning cold) And you. Running errands for her? If you weren't Oleg’s new little pet, you’d be facing some serious… market correction. But as Oleg has pointed out, enough of our blood has been shed.
He pockets the envelope.
SLIMY SASHA: Tell the old woman her… generous contribution has been received. But it doesn’t buy her peace. It just buys her a little more time. Now, get lost before I change my mind about your protected status.
Pavel’s fists are clenched. He turns, defeated, and walks out of the alley.
* [Leave the alley.] -> Scene_17_The_Whistle

VAR sasha_confronted = false

// =========================================================================
// == SCENE 17: A GHOST IN THE MACHINE
// =========================================================================
// This script follows immediately after Scene 16 ends.

-> Scene_17_The_Whistle

=== Scene_17_The_Whistle ===
+ [<b>EXT. NORILSK OPEN WORLD - COURTYARDS - CONTINUOUS</b>] -> Reveal_Whistle_Scene

=== Reveal_Whistle_Scene ===
<b>EXT. NORILSK OPEN WORLD - COURTYARDS - CONTINUOUS</b>
Pavel walks quickly away from the East Alleyway, his paranoia heightened. Suddenly, a sharp, distinct WHISTLE cuts through the frigid air. It comes again, insistent, from the direction of the TALLEST RESIDENTIAL BUILDING – and the hidden alcove.
PAVEL MERZLIAKOV (V.O.): Could it be? Valera? Or was it another one of Oleg’s games? In this city, hope was just another word for bait.
Pavel nervously scans his surroundings, then picks up a short, heavy [METAL PIPE].
+ [Investigate the whistle.] -> Scene_17_The_Reunion

=== Scene_17_The_Reunion ===
+ [<b>EXT. NORILSK OPEN WORLD - TALLEST RESIDENTIAL BUILDING BACKYARD - CONTINUOUS</b>] -> Reveal_Reunion_Scene

=== Reveal_Reunion_Scene ===
<b>EXT. NORILSK OPEN WORLD - TALLEST RESIDENTIAL BUILDING BACKYARD - CONTINUOUS</b>
Pavel nervously squeezes through the gap, pipe held ready. VALERA steps out from behind the bins. He looks more ragged, jumpier than before. Pavel raises the pipe, checking his swing just in time.
+ [Lower the pipe.] -> Pavel_Greets_Valera

=== Pavel_Greets_Valera ===
PAVEL MERZLIAKOV: (Gasping) Valera! Christ, I almost… Where the hell have you been?
VALERA: (A grim, tired smile) Easy, Pasha. Still jumpy, eh? Good. Been… busy. Orchestrating a little chaos. Stirring Oleg’s pot.
+ [Ask about the dead man.] -> Pavel_Asks_Dead_Man

=== Pavel_Asks_Dead_Man ===
PAVEL MERZLIAKOV: That… that mess on University Street? The dead man… that was you?
VALERA: Didn’t pull the trigger myself, kid. But I sure as hell loaded the gun and pointed it. Made one of Oleg's wolves look like he was biting the hand that feeds. Oleg… he did the rest.
+ [Question his sanity.] -> Pavel_Questions_Sanity

=== Pavel_Questions_Sanity ===
PAVEL MERZLIAKOV: (Stunned) You… you framed him? You’re playing puppet master with Oleg’s crew? Valera, are you insane?
VALERA: (His eyes gleam) Someone had to give you breathing room, Pasha! Oleg and his hounds were sniffing too close to your door after Anna. I told you I had a plan. You want to survive these jackals, student? You don't just hide. You learn their ways. You use their own damn tricks against them.
+ [Warn him about Oleg.] -> Pavel_Warns_Valera

=== Pavel_Warns_Valera ===
PAVEL MERZLIAKOV: "Ends well"? Valera, Oleg’s not a fool. If he figures out it was you…
VALERA: (Nods grimly) Oh, he’s sniffing close, alright. The old dog’s luck is running thin. That’s why I whistled. Gotta go deeper. Vanish again. Look, I might have bought us some time. But it won’t last.
-> Scene_17_The_Gift

=== Scene_17_The_Gift ===
VALERA: (He reaches into his pocket, pulls out a dirty roll of Ĵubles - Ĵ10,000) Here. My share from… before. And a bit extra. Use it wisely. Keep your head down. This… all this… it was mostly for you. Don’t make it for nothing.
+ [Take the money.] -> Pavel_Takes_Money

=== Pavel_Takes_Money ===
Pavel takes the money.
+ [Try to thank him.] -> Pavel_Thanks_Valera

=== Pavel_Thanks_Valera ===
PAVEL MERZLIAKOV: Valera, I...
VALERA: No need for waterworks, Pasha. Just survive. Now, I’m smoke. Don’t follow me. Don’t even look like you know me if you see me again.
Valera gives Pavel one last, hard look, then melts back into the shadows.
PAVEL MERZLIAKOV (V.O.): He’d danced with wolves to give me a reprieve. And now they were hunting him. Every Juble in my hand felt like a nail in his coffin.
+ [Decide what to do next.] -> Decide_After_Valera

=== Decide_After_Valera ===
// This knot now correctly directs the player.
{ sasha_confronted:
    // If you met Sasha, you know Zinaida is in danger.
    -> Warn_Zinaida_Option
- else:
    // If you skipped the Sasha quest, you have no reason to warn her.
    -> Scene_19_The_Incident
}

=== Warn_Zinaida_Option ===
The thought of Zinaida, another pawn in Sasha's game, flashes in your mind. You have to warn her.
+ [Go find Zinaida.] -> Scene_18_The_Warning

// =========================================================================
// == SCENE 18: THE UNRAVELLING (NOW CONDITIONAL)
// =========================================================================

=== Scene_18_The_Warning ===
+ [<b>EXT. UNIVERSITY STREET - NEAR RESIDENTIAL BUILDING - CONTINUOUS</b>] -> Reveal_Zinaida_Scene

=== Reveal_Zinaida_Scene ===
<b>EXT. UNIVERSITY STREET - NEAR RESIDENTIAL BUILDING - CONTINUOUS</b>
Pavel finds ZINAIDA pacing nervously, right where he left her. She spots him, and her face falls further at his grim expression.
-> Zinaida_Dialogue_Start

=== Zinaida_Dialogue_Start ===
ZINAIDA MIHAILOVNA: (Fearing the worst) Sasha… he didn’t…
* [Tell her the bad news.] -> Pavel_Warns_Zinaida_Run

=== Pavel_Warns_Zinaida_Run ===
PAVEL MERZLIAKOV: (Voice urgent, charged with fresh fear) He took the money, Zinaida Mihailovna. He knows you have more. He called you "investment material." Listen to me. You have to leave. Now. Take whatever you can and get out of this city. They won’t stop. They consume.
Zinaida sags against the cold brick wall.
ZINAIDA MIHAILOVNA: Leave…? But where, Pasha? Where does an old woman with nothing run to?
* [Urge her again. Plead with her.] -> Pavel_Pleads_Zinaida

=== Pavel_Pleads_Zinaida ===
PAVEL MERZLIAKOV: (His voice cracks with a desperation that mirrors his own) Anywhere is better than waiting for them to come for you! Please, Zinaida Mihailovna. Don’t become another… another ghost on a missing poster. Don't let them win.
Zinaida looks at the Ĵ5,000 in her trembling hand—the money she promised him for the job. She presses it into Pavel's hand.
ZINAIDA MIHAILOVNA: You need it more right now. You've done enough charity for those bastards.
* [Take the money.] -> Pavel_Accepts_Zinaida_Payment

=== Pavel_Accepts_Zinaida_Payment ===
PAVEL MERZLIAKOV: Zinaida Mihailovna...
ZINAIDA MIHAILOVNA: (A broken whisper) Maybe… maybe you’re right, son.
She gives a slow, defeated nod, then shuffles into the dark entryway of her building, a small, broken figure against the vast, indifferent concrete.
* [Walk away.] -> Scene_19_The_Incident

// =========================================================================
// == SCENE 19: THE CORRUPTION OF INNOCENCE
// =========================================================================
// This script follows immediately after Scene 18 ends.

-> Scene_19_The_Incident

=== Scene_19_The_Incident ===
+ [<b>EXT. NORILSK OPEN WORLD - PLAYGROUND - LATER</b>] -> Reveal_Playground_Scene

=== Reveal_Playground_Scene ===
<b>EXT. NORILSK OPEN WORLD - PLAYGROUND - LATER</b>
Pavel walks through a desolate, snow-dusted courtyard playground. He's deeply troubled. Ahead, he sees ALYOSHA and MISHA. Misha is expertly maneuvering his [PLYWOOD DRONE], showing off.
MISHA: See? Easy. You just gotta have the touch.
ALYOSHA (defensively): I could do it! Let me try!
MISHA (scoffs): You? You’d crash it in two seconds. This ain't a toy, it's a precision instrument.
Alyosha, remembering Pavel's twisted lesson on "respect," lunges and grabs Misha in a clumsy but surprisingly strong chokehold.
ALYOSHA (Straining): It’s a… a firm handshake! For respect!
+ [Rush forward.] -> The_Crash

=== The_Crash ===
Misha, terrified, drops the drone controller. The drone wobbles, then careens wildly, SMACKING into Misha’s arm. A plastic PROPELLER snaps with a sharp crack. A thin trickle of BLOOD wells from a shallow cut, bright red against the dirty snow.
MISHA (Gasping, panicked): Get off me, you psycho! What are you doing?!
Pavel arrives as Misha, crying and clutching his bleeding arm, scrambles away from Alyosha.
MISHA (Sobbing, pointing at Alyosha then Pavel): He’s crazy! You’re both crazy! He attacked me! My drone! I’m telling my dad!
Misha runs off, disappearing into one of the grim apartment block entrances. Pavel is left with a terrified, confused Alyosha, who is staring at the blood on the snow.
The broken [BLOODY DRONE PROPELLER] lies nearby.
+ [Pocket the broken propeller.] -> Grab_The_Propeller

=== Grab_The_Propeller ===
Pavel quickly picks up the [BROKEN DRONE PROPELLER], pocketing it almost automatically. His mind is racing. The shadows in the courtyard seem to twist into accusatory shapes.
+ [Grab Alyosha's arm.] -> Dragging_Alyosha_1

=== Dragging_Alyosha_1 ===
PAVEL MERZLIAKOV (Voice strained, pulling Alyosha away): We have to go. Now, Alyosha. Now!
ALYOSHA (Whimpering): But… Pasha… the handshake… respect… I just wanted...
+ [Keep dragging him towards the apartment.] -> Dragging_Alyosha_2

=== Dragging_Alyosha_2 ===
PAVEL MERZLIAKOV (Dragging him, his words a torrent of panicked guilt): No! Not like that! I was wrong, Alyosha! I lied! It's not a game! Hurting people is never respect! It's... Run!
+ [Flee to the apartment building.] -> Scene_20_The_Barricade

// =========================================================================
// == SCENE 20: THE FINAL RECKONING
// =========================================================================
-> Scene_20_The_Barricade

=== Scene_20_The_Barricade ===
<b>INT. PAVEL’S APARTMENT - CONTINUOUS</b>
Pavel shoves Alyosha towards the stairs.
PAVEL MERZLIAKOV: Go! Tell your parents to lock the doors! Don’t open for anyone!
Alyosha scrambles up the stairs without another word.
+ [Slam the apartment door shut.] -> Barricade_Door_1

=== Barricade_Door_1 ===
Pavel slams his own apartment door, the sound echoing in the stairwell. His heart hammers against his ribs. He frantically looks for something, anything, to block the door.
+ [Shove the heavy metal drawer against the door.] -> Barricade_Door_2

=== Barricade_Door_2 ===
The drawer screeches across the floor as he shoves it into place. It's not much, but it's something.
A LOUD, AUTHORITATIVE KNOCK on the door. Pavel freezes.
The knock comes again, HARDER. Then a violent PUSH. The makeshift barricade groans.
More HEAVY BLOWS rain down on the door. With a final, splintering CRASH, the heavy cabinet topples inwards.
-> Scene_20_The_Arrival

=== Scene_20_The_Arrival ===
The apartment door bursts open. OLEG stands framed in the doorway, a cruel smirk on his face, flanked by at least SIX THUGS. They spill into the tiny apartment, a tide of menace. Two carry in a new, human-sized [INSULATED ICE BOX] and dump it heavily in the center of the room.
Oleg advances slowly on Pavel, who scrambles backwards until his back hits the wall. Oleg looms over him.
OLEG: Such an effort with the furniture, student. Who were you trying to keep out? Me? Or the ghosts of your good deeds? Speaking of your dear friend Valera…
He gestures to the ice box.
OLEG: He was a very, very busy little rat. Caused me significant… operational restructuring. Tell me, student, were you his accomplice?
A THUG roughly grabs Pavel by the hair, yanking his head up.
OLEG: Because if you were… perhaps we should make room for you in there with him.
+ [Deny everything.] -> Pavel_Denies_Accomplice

=== Pavel_Denies_Accomplice ===
PAVEL MERZLIAKOV: (Terrified, voice cracking) No! I swear! I didn’t know what he was doing! He said he was trying to… to help me!
OLEG (Nods to the THUG, who shoves Pavel’s head back against the wall. Voice cold): A shame he "resisted arrest" so… vigorously. I had so many questions for him. It would have been an... illuminating conversation. He cost me. Dearly. And now, Valera will pay every last Juble of that debt with what’s left of his miserable carcass.
-> Scene_20_The_Rant

=== Scene_20_The_Rant ===
OLEG (Pacing, radiating violence): And you, Merzliakov. You’ve been a thorn in my side from day one. Remember our little chat in your stairwell?! That little pharmacy adventure! Playing savior to every washed-up old hag like Zinaida! And Anna! Oh how pissed you were when I turned off her phone, after I made it abundantly clear she was my property!
He grabs Pavel by the collar, yanking him forward until their faces are inches apart.
OLEG: Did you think I was a fool? That your pathetic little rebellions would go unnoticed in my city? You are alive right now because I find some small amusement in your struggles!
+ [Gasp back that you had to survive.] -> Pavel_Justifies

=== Pavel_Justifies ===
PAVEL MERZLIAKOV: (Gasping) I had to survive! You took it all! You left me with nothing!
OLEG (Shoves Pavel back against the wall with contempt): Money? This isn't a wage dispute! This is about power, about my order! You earn my tolerance through absolute obedience!
-> Scene_20_The_Ultimatum

=== Scene_20_The_Ultimatum ===
OLEG (Hissing): You are a tool, Merzliakov! And when a tool shows signs of independent thought… it gets re-calibrated or discarded! I am already auditioning replacements. Professionals who aren't crippled by a conscience. This is your final opportunity. Your last loyalty test.
He yanks a new [INSTRUCTION SHEET] from his coat, crumples it slightly, and throws it at Pavel’s face. It flutters to the floor.
OLEG: Valera. His lungs. They’re still… marketable. He made a mess. He pays for it. You facilitate. You prove you’re still a useful tool, maybe we can overlook your recent… indiscretions. Do not. Fuck. This. Up.
Oleg strides out of the apartment. Most of the thugs follow, but two remain, blocking the exit, their presence a suffocating weight. The door is left ajar.
Pavel stares at the instruction sheet on the floor, then at the ice box containing his friend.
+ [Pick up the instruction sheet.] -> Read_Valera_Instructions

=== Read_Valera_Instructions ===
Pavel's hand trembles as he picks up the sheet.
    <b>[INSTRUCTION SHEET - URGENT PROCUREMENT ORDER №742]</b>
    <b>ITEM:</b> LUNGS (BILATERAL), HUMAN - TYPE 1 (PRIME)
    <b>RECIPIENT BLOOD PROFILE:</b> A-POSITIVE (SOURCE MATCH CONFIRMED)
    <b>PROCUREMENT PROTOCOL:</b> STANDARD THORACIC CAVITY ACCESS.
    <b>HANDLING:</b> IMMEDIATE COOLING POST-EXTRACTION.
    <b>SURGEON'S CUT:</b> 1.5% (ONE POINT FIVE PERCENT) OF FINAL SALE VALUE - ADJUSTED.
+ [Let the sheet fall.] -> Valera_Prepare_For_Surgery

=== Valera_Prepare_For_Surgery ===
He lets the sheet drop. His gaze moves to the ice box containing his friend. The animalistic sound in his throat becomes a choked sob.
+ [Begin the dissection.]
    ~ integrity_score = 100
    ~ time_taken = 0
    He opens the textbook. The pages feel heavy, like tombstones. His own hands are now stained.
        -> VALERA_CH1_Access

// =========================================================================
// == VALERA'S SURGERY LOOP
// =========================================================================

=== VALERA_CH1_Access ===
    <b>CHAPTER 1 (RIGHT LUNG): THORACIC ACCESS</b>
    <b>INSTRUCTION:</b> "Bilateral access required. Median sternotomy or wide anterior thoracotomy. Expose pleural cavities. Speed and exposure are paramount."
    
    + [Use the bone saw to perform a median sternotomy.]
        A grim task. The sound of the saw against bone is a high-pitched scream.
        -> VALERA_CH2_Mobilization
    + [He hesitates, remembering Valera's stories. This feels too much like butchery.]
        ~ time_taken += 1
        The memory of Valera's voice, his cynical laugh, stays Pavel's hand. He has to force himself to make the cut.
        -> VALERA_CH2_Mobilization
    + [He works with frantic, sloppy speed, trying to get it over with.]
        ~ integrity_score -= INTEGRITY_PENALTY
        The saw slips, scoring deep into a rib. A mistake born of revulsion.
        -> VALERA_CH2_Mobilization
        
=== VALERA_CH2_Mobilization ===
    <b>CHAPTER 2 (RIGHT LUNG): LUNG MOBILIZATION & HILUM EXPOSURE</b>
    <b>INSTRUCTION:</b> "Mobilize right lung. Gently retract to expose hilum. Identify pulmonary artery, veins, and main bronchus. Avoid tearing visceral pleura."
    
    + [Carefully retract the lung to expose the hilum.]
        The lung tissue is surprisingly resilient. He works gently, following the textbook's guidance.
        -> VALERA_CH3_Ligation
    + [His hands shake. He's touching his friend's lung. The thought is paralyzing.]
        ~ time_taken += 1
        A wave of nausea and grief washes over him. He pulls back for a moment, steadying his breath before continuing the delicate work.
        -> VALERA_CH3_Ligation
    + [He pulls impatiently, tearing the pleural lining.]
        ~ integrity_score -= INTEGRITY_PENALTY
        A slight tearing sound. Not catastrophic, but a sign of his fraying composure.
        -> VALERA_CH3_Ligation

=== VALERA_CH3_Ligation ===
    <b>CHAPTER 3 (RIGHT LUNG): HILAR VESSEL LIGATION</b>
    <b>INSTRUCTION:</b> "Isolate and ligate pulmonary artery and veins (right). Secure knots are critical to prevent massive hemorrhage. Work methodically."
    
    + [Isolate and ligate each vessel cleanly.]
        The familiar, grim rhythm returns. Clamp, tie. Clamp, tie. He feels like a machine.
        -> VALERA_CH4_Division
    + [He imagines Valera scoffing at his slow, deliberate knots.]
        ~ time_taken += 1
        "An old dog learns a few fences," Valera had said. Pavel feels like he's building his own cage, one knot at a time.
        -> VALERA_CH4_Division
    + [His fingers feel clumsy. One of the ligatures slips and has to be redone.]
        ~ integrity_score -= INTEGRITY_PENALTY
        A surge of frustration. He'd done this before. Why was it so hard now?
        -> VALERA_CH4_Division

=== VALERA_CH4_Division ===
    <b>CHAPTER 4 (RIGHT LUNG): HILAR VESSEL & BRONCHUS DIVISION</b>
    <b>INSTRUCTION:</b> "Divide ligated vessels. Transect main bronchus (right). Ensure clamp placement on bronchial stump to prevent lung collapse/contamination."

    + [Sever the vessels and clamp and cut the bronchus as instructed.]
        The scalpel, then the heavy shears. The right lung is almost free.
        -> VALERA_CH5_Removal
    + [He looks at Valera's face, a silent apology, before cutting the bronchus.]
        ~ time_taken += 1
        "Sorry, old dog," he whispers to the empty room.
        -> VALERA_CH5_Removal
    + [The heavy shears feel unwieldy. The cut through the bronchus is ragged.]
        ~ integrity_score -= INTEGRITY_PENALTY
        It takes more force than he expected. The cartilage cracks and splinters. A messy job.
        -> VALERA_CH5_Removal

=== VALERA_CH5_Removal ===
    <b>CHAPTER 5 (RIGHT LUNG): LUNG REMOVAL</b>
    <b>INSTRUCTION:</b> "Excise right lung. Remove carefully from thoracic cavity. Place immediately into designated transport container."

    + [Lift the right lung out and place it in the cooler.]
        The organ is heavy, dense. He places it in the cryo-unit. One down.
        -> VALERA_CH6_Prepare_Left
    + [He stares at the space where the lung used to be. The emptiness is profound.]
        ~ time_taken += 1
        The thoracic cavity looks like a ravaged landscape. He feels a part of himself has been carved out too.
        -> VALERA_CH6_Prepare_Left
    + [He drops the lung into the cooler with a thud, splattering fluids.]
        ~ integrity_score -= INTEGRITY_PENALTY
        No ceremony. Just another piece of meat. He slams the cooler lid shut.
        -> VALERA_CH6_Prepare_Left

=== VALERA_CH6_Prepare_Left ===
    <b>CHAPTER 6: PREPARE FOR LEFT LUNG HARVEST</b>
    <b>INSTRUCTION:</b> "Procedure identical for left lung. Check instruments. Manage fatigue. Maintain precision despite repetition."
    
    The repetition is the worst part. He feels the last of his student's detachment giving way to a craftsman's grim routine.
    + [Turn the textbook page and prepare for the second lung.]
        -> VALERA_CH7_Exposure
        
=== VALERA_CH7_Exposure ===
    <b>CHAPTER 7 (LEFT LUNG): HILUM EXPOSURE</b>
    <b>INSTRUCTION:</b> "Expose left lung hilum. Retract mediastinal structures as necessary. Identify key vessels and bronchus."

    + [Retract the heart and other tissues to expose the left hilum.]
        He works with a newfound, horrifying efficiency. The structures are familiar now.
        -> VALERA_CH8_Ligation
    + [He thinks of Valera's Kolyma tattoo. A story he'll never get to hear.]
        ~ time_taken += 1
        What horrors had Valera seen to make him so hard? Pavel was learning, the hard way.
        -> VALERA_CH8_Ligation
    + [His movements are jerky, his focus starting to blur from fatigue.]
        ~ integrity_score -= INTEGRITY_PENALTY
        He nicks a small vessel. Not a disaster, but another mark of his degradation.
        -> VALERA_CH8_Ligation
        
=== VALERA_CH8_Ligation ===
    <b>CHAPTER 8 (LEFT LUNG): HILAR VESSEL LIGATION</b>
    <b>INSTRUCTION:</b> "Isolate and ligate pulmonary artery and veins (left). Maintain ligation security. Speed is secondary to accuracy."
    
    + [Repeat the ligation process on the left vessels.]
        The same grim dance. Clamp, tie. Clamp, tie. The motions are automatic.
        -> VALERA_CH9_Division
    + [He wonders if Oleg's niece will ever know the cost of her new breath.]
        ~ time_taken += 1
        Two lungs for a new life. A fair trade, in Oleg's monstrous calculus.
        -> VALERA_CH9_Division
    + [Fatigue makes his fingers stiff. He has to re-tie a knot that feels loose.]
        ~ integrity_score -= INTEGRITY_PENALTY
        He can feel the minutes stretching into an eternity. His body aches.
        -> VALERA_CH9_Division
        
=== VALERA_CH9_Division ===
    <b>CHAPTER 9 (LEFT LUNG): HILAR VESSEL & BRONCHUS DIVISION</b>
    <b>INSTRUCTION:</b> "Divide ligated vessels. Transect main bronchus (left). Secure bronchial stump. Final organ retrieval."
    
    + [Cut the vessels and bronchus, freeing the left lung.]
        The final cuts. The body is now just a hollowed-out shell.
        -> VALERA_CH10_Removal
    + [He sees Valera's face in his mind's eye, giving him a grim, knowing nod.]
        ~ time_taken += 1
        "Trust an old dog," Valera had said. Pavel trusted him, and this is where it led.
        -> VALERA_CH10_Removal
    + [He slams the shears through the bronchus, a burst of final, angry energy.]
        ~ integrity_score -= INTEGRITY_PENALTY
        He wants it to be over. The violence is a release.
        -> VALERA_CH10_Removal
        
=== VALERA_CH10_Removal ===
    <b>CHAPTER 10 (LEFT LUNG): LUNG REMOVAL</b>
    <b>INSTRUCTION:</b> "Excise left lung. Ensure complete removal. Confirm both organs are secured for transport."
    
    + [Place the left lung in the cooler alongside the right.]
        Two lungs. The job is done. He closes the lid on the cooler, and on his friendship with Valera.
        -> Valera_Harvest_Calculation
    + [He looks at the two organs, nestled together. A matched set.]
        ~ time_taken += 1
        They look so small, so inert. It's hard to believe they once held a life.
        -> Valera_Harvest_Calculation
    + [He handles the lung roughly, almost dropping it before securing it.]
        ~ integrity_score -= INTEGRITY_PENALTY
        His revulsion is a physical force. He shoves the organ into the box.
        -> Valera_Harvest_Calculation

// =========================================================================
// == VALERA'S CALCULATION & AFTERMATH
// =========================================================================

=== Valera_Harvest_Calculation ===
    // Calculate the final pay based on performance.
    ~ temp final_value_base = VALERA_BASE_PAY * (integrity_score / 100.0)
    ~ temp penalty_amount = time_taken * TIME_PENALTY_MODIFIER
    ~ final_pay = final_value_base - penalty_amount
    
    // Ensure the value doesn't go below a certain floor (e.g., 20% of base)
    { final_pay < VALERA_BASE_PAY * 0.2:
        ~ final_pay = VALERA_BASE_PAY * 0.2
    }

    // Determine Oleg's reaction based on a combined score.
    { integrity_score - (time_taken * 5) >= 75:
        -> Valera_Outcome_Good
    - else:
        { integrity_score - (time_taken * 5) > 40:
            -> Valera_Outcome_Bad
        - else:
            -> Valera_Outcome_Fail
        }
    }
    
=== Valera_Outcome_Good ===
    The organs are viable. He works with a numb efficiency, placing the lungs in their cooler.
        Oleg will have his product.
    ~ promised_pay += final_pay
    
    + [Continue.] -> Valera_Aftermath
    
=== Valera_Outcome_Bad ===
    The lungs are bruised and damaged from his rough handling. They might still be usable, but the quality is poor.
    
    Oleg will not be happy with this.
    ~ promised_pay += final_pay
    
    * [Continue.] -> Valera_Aftermath

=== Valera_Outcome_Fail ===
    A disaster. The organs are too damaged, the procedure a complete failure. The product is worthless.
    Pavel's hands are slick with his friend's blood, and he has nothing to show for it but a fresh wave of terror.
    
    * [He has to try again. There is no other choice.]
        ~ integrity_score = 100
        ~ time_taken = 0
        -> VALERA_CH1_Access

=== Valera_Aftermath ===
    Pavel stands back from the table. The room is silent except for his own ragged breathing.
    He carefully retrieves the piece of Valera's skin bearing the Kolyma tattoo, a grim token for a grim collection.
    ~ has_valeras_memento = true
    
    + [Continue.] -> Harvest_Results_Screen("VALERA", -> Scene_21_The_Torment)


// =========================================================================
// == SCENE 21: THE ABYSS STARES BACK
// =========================================================================


-> Scene_21_The_Torment

=== Scene_21_The_Torment ===
+ [<b>INT. PAVEL’S APARTMENT - POLAR DAY (DECEMBER 17)</b>] -> Reveal_Torment_Scene

=== Reveal_Torment_Scene ===
<b>INT. PAVEL’S APARTMENT - POLAR DAY (DECEMBER 17)</b>
The apartment is cleaner, starker. Pavel sits hunched at his small table, staring at a makeshift [SPECIMEN JAR] containing VALERA'S KOLYMA TATTOOED SKIN. His hallucinations are more pronounced now; whispers seem to emanate from the walls.
VALERA (V.O.): (A faint, ethereal whisper) Don't let 'em win, Pasha… Don’t let this city… take it all…
* [Reach for the jar, then pull his hand back.] -> Trigger_Olegs_Arrival

=== Trigger_Olegs_Arrival ===
Pavel's hand trembles as it nears the cold glass of the jar, then recoils as if burned. Just then, the apartment door creaks open.
OLEG stands in the doorway, alone this time. He looks almost subdued. He takes in the room, his gaze lingering on Valera’s jar.
OLEG: (Voice quiet, unsettling) Still curating your little collection of sorrows, student? Or have you started a dialogue with the dearly departed?
Pavel jumps violently, spinning around.
* [Scramble back.] -> Pavel_Confronts_Oleg_Again

=== Pavel_Confronts_Oleg_Again ===
PAVEL MERZLIAKOV: Oleg! What… what do you want now? There’s nothing left to take!
OLEG: (Walks further into the room) One can always find new… acquisitions. I find myself in a… delicate situation, Merzliakov. One that requires a certain… finesse. My usual team would… frighten the source.
OLEG: My niece. My sister’s only child. She’s fading. Her kidneys… both have failed. She needs a transplant. Urgently.
* [Wait, dreading what's next.] -> Oleg_Reveals_The_Match

=== Oleg_Reveals_The_Match ===
OLEG: My connections at the city hospital have been… diligent. Cross-referencing records. Your little neighbor, Alyosha… the boy with the pacemaker… a rather detailed medical file, thanks to that little device. Blood type, tissue markers… a perfect match. Almost miraculous.
Pavel’s face drains of all color. He takes an involuntary step back.
* [Whisper his name in horror.] -> Pavel_Whispers_Alyosha

=== Pavel_Whispers_Alyosha ===
PAVEL MERZLIAKOV: (A choked, horrified whisper) Alyosha…? No… No, you can’t… He’s a child!
OLEG: (Chillingly calm) A child with two healthy kidneys. My niece requires both for the best chance of long-term survival. A tragedy for him, perhaps, but a miracle for her. You see the poetry in that, don't you? My usual… procurement team… they handle adults. Efficiently. But a child… it requires a softer hand. Someone the child trusts. Someone like "Pasha," the kind medical student.
OLEG: Unless… you have a readily available alternative?
* [Frantically search for the broken propeller.] -> Blood_Test_QTE_1

=== Blood_Test_QTE_1 ===
Pavel's mind races. The drone kid... Misha... the blood. He frantically searches the apartment, finding the [BROKEN DRONE PROPELLER] where he'd tossed it.
* [Prepare a slide.] -> Blood_Test_QTE_2

=== Blood_Test_QTE_2 ===
He uses a crude kit from his medical supplies, scraping a flake of dried blood from the propeller onto a glass slide.
* [Add a drop of reagent.] -> Blood_Test_QTE_3

=== Blood_Test_QTE_3 ===
His hand shaking, he adds a single drop of reagent. He watches, praying for a match that isn't there.
<b>BLOOD TEST RESULT: TYPE B+ (MISMATCH FOR RECIPIENT: TYPE O-)</b>
Pavel stares at the result, his last, desperate hope extinguished.
* [State the results, defeated.] -> Pavel_States_Mismatch

=== Pavel_States_Mismatch ===
PAVEL MERZLIAKOV: (Voice a ragged whisper) He’s… not compatible.
OLEG: (A slow, almost sympathetic nod) A terrible shame. So, it falls to Alyosha. A healthy boy. With such loving parents. It would be a tragedy if their grief were… compounded by other unforeseen misfortunes. This city is so full of them.
-> Scene_21_The_Ultimatum

=== Scene_21_The_Ultimatum ===
OLEG: (His voice hardens) My niece’s life is on the line, student. And by extension, so is your… continued usefulness. You do this for me, you save her, and your slate with me is wiped clean. Your Ĵ300,000 tuition, delivered. You walk away from me, from this city, from this life. This is how you uncomplicate things.
He places a heavy hand on Pavel’s shoulder, his grip like iron.
OLEG: So, Pavel. Are you going to be the instrument of a young girl’s salvation? Or will your pathetic sentimentality sign her death warrant, and quite possibly your own? I need to hear the words, student. I need you to say, "I will save your niece." No hesitation. No argument. Just the promise.
-> Scene_21_The_Choice

=== Scene_21_The_Choice ===
// Timed choice section.
+ (stare) [Stare in Defiant Silence]
    Oleg’s grip tightens painfully.
    OLEG: "Your silence is an answer, student. A wrong one. Try again."
    -> Scene_21_The_Choice
+ (plead) ["He’s just a child, Oleg… there has to be another way…"]
    OLEG: "There is no other way that involves my niece living. The words, Pavel."
    -> Scene_21_The_Choice
+ (nod) [Give a broken nod.]
    -> commit_to_oleg
+ (timeout) -> commit_to_oleg

=== commit_to_oleg ===
OLEG: (Voice like a vice) The words. Now.
* [Break. Say the words.] -> Pavel_Commits

=== Pavel_Commits ===
PAVEL MERZLIAKOV: (Voice hollow, shattered, the fight completely gone) I... I will save your niece.
OLEG: (Removes his hand, a faint, almost invisible smile touching his lips.) Excellent. I always knew you were a pragmatist at heart. You have until the New Year. December 31st. Deliver the package by then. For her sake. And, most importantly, for yours.
Oleg turns and walks out, leaving Pavel in the suffocating silence.
* [Continue.] -> Scene_22_The_Lure

// =========================================================================
// == SCENE 22: THE LAMB
// =========================================================================
// This script follows immediately after Scene 21 ends.

-> Scene_22_The_Lure

=== Scene_22_The_Lure ===
+ [<b>EXT. OUTSIDE OF PAVEL'S APARTMENT - POLAR DAY (DECEMBER 27)</b>] -> Reveal_Lure_Scene

=== Reveal_Lure_Scene ===
<b>EXT. OUTSIDE OF PAVEL'S APARTMENT - POLAR DAY (DECEMBER 27)</b>
Ten days have passed. The POLAR NIGHT is at its deepest. Pavel is a wreck. He makes his way from the desolate playground towards his apartment building. He sees him: ALYOSHA. He is alone, listlessly drawing in the snow with a stick. Pavel stops, his heart a cold stone.
ANNA (V.O.): (Whispering distorted) Look at him… so small… like a lamb…
VALERA (V.O.): (A gravelly, sorrowful whisper) This ain’t you, Pasha… This ain’t the way…
* [Force a smile and approach Alyosha.] -> Scene_22_The_Lie_1

=== Scene_22_The_Lie_1 ===
Pavel forces a ghastly imitation of a warm smile on his face. He kneels as he approaches Alyosha.
PAVEL MERZLIAKOV: (Voice overly gentle) Alyosha! There you are. I… I’ve been looking for you.
ALYOSHA: (Cautiously) Pasha…? Mama said… maybe you weren’t feeling well.
* [Lie. Tell him the "good news".] -> Scene_22_The_Lie_2

=== Scene_22_The_Lie_2 ===
PAVEL MERZLIAKOV: (Forces a light chuckle) Just a bit tired. But I have good news! The bad man… Oleg… he’s gone. For good. We… we won. Everything is going to be alright now.
ALYOSHA: (Eyes widen slightly) Gone? Really?
* [Build on the lie. Mention Misha.] -> Scene_22_The_Lie_3

=== Scene_22_The_Lie_3 ===
PAVEL MERZLIAKOV: (Nods, his smile a grotesque mask) Really. And remember Misha? His dad wants you and Misha to be friends again. He wants us all to say sorry. Forgiveness.
ALYOSHA: (Confused) Say sorry…? For his drone?
* [Set the trap. Mention the broken propeller.] -> Scene_22_The_Bait

=== Scene_22_The_Bait ===
PAVEL MERZLIAKOV: Exactly! And remember how he got that little cut? Well, guess what? I found that broken piece! I have it upstairs. We could take it to Misha together. As a… a peace offering. What do you say?
* [Hold out your hand.] -> Take_His_Hand

=== Take_His_Hand ===
Pavel holds out his hand. Alyosha hesitates for a moment, looking at Pavel's strained smile and the strange, desperate light in his eyes. But the idea of making up with Misha is appealing.
ALYOSHA: (Slowly, eagerness returning) You… you have the propeller? Okay… Okay, Pasha! Let’s go get it!
Alyosha takes Pavel’s hand. It feels small and trusting. Pavel’s hand trembles.
PAVEL MERZLIAKOV (V.O.): (Fragmented whispers) No… don’t do it… monster… forgive me… for their sake… my only way out… so small…
* [Lead him to the apartment building.] -> Scene_22_The_End

=== Scene_22_The_End ===
<b>INT. PAVEL’S APARTMENT - CONTINUOUS</b>
Pavel leads Alyosha towards the entrance of his apartment building. The door closes behind Alyosha.
FADE TO BLACK.
* [He opens the textbook one last time.] -> ALYOSHA_Harvest_Start

=== ALYOSHA_Harvest_Start ===
    <b>INT. PAVEL’S APARTMENT - CONTINUOUS</b>
    
    The apartment door closes behind Alyosha.
    FADE TO BLACK.
    * [He opens the textbook one last time.]
        ~ integrity_score = 100 // Reset scores for new surgery
        ~ time_taken = 0
        The pages are stiff with dried fluids. The diagrams seem to mock him. This time, the horror is unbearable.
        -> ALYOSHA_CH1_Access

// =========================================================================
// == ALYOSHA'S SURGERY LOOP
// =========================================================================

=== ALYOSHA_CH1_Access ===
    <b>CHAPTER 1: ABDOMINAL ACCESS (MIDLINE LAPAROTOMY)</b>
    <b>INSTRUCTION:</b> "Midline laparotomy. Child anatomy requires utmost precision. Expose peritoneal cavity. Control emotional response; tremor is unacceptable."
    
    + [His hands tremble violently. He can barely hold the scalpel.]
        ~ integrity_score -= INTEGRITY_PENALTY
        ~ time_taken += 1
        It's a child. It's Alyosha. The scalpel feels alien in his hand, a venomous snake. He makes a hesitant, shallow cut.
        -> ALYOSHA_CH2_Exposure
    + [He closes his eyes, trying to picture the diagram, not the boy on the table.]
        ~ time_taken += 1
        He focuses on the abstract lines of the textbook, a desperate attempt at detachment. The cut is cleaner, but the denial takes time.
        -> ALYOSHA_CH2_Exposure
    + [A wave of self-loathing fuels a reckless, angry cut.]
        ~ integrity_score -= (INTEGRITY_PENALTY * 2) // Higher penalty for this act
        Monster. He is a monster. The thought fuels a hateful energy, and he cuts too deep, too fast.
        -> ALYOSHA_CH2_Exposure

=== ALYOSHA_CH2_Exposure ===
    <b>CHAPTER 2: TRANSPERITONEAL ACCESS TO RETROPERITONEUM</b>
    <b>INSTRUCTION:</b> "Retract intestines gently to expose retroperitoneal space. Identify kidneys. Avoid damaging mesenteric vessels."

    + [He gently retracts the bowels, his touch surprisingly delicate.]
        For a moment, the student takes over. A flash of clinical precision in a sea of despair.
        -> ALYOSHA_CH3_Mobilization
    + [He remembers Alyosha's crude chalk drawing of the sun. He has to stop for a moment.]
        ~ time_taken += 1
        The image of the blue sun, a child's simple joy, burns in his mind. He has to fight back tears to continue.
        -> ALYOSHA_CH3_Mobilization
    + [He handles the tissues roughly, his grief manifesting as brutal impatience.]
        ~ integrity_score -= INTEGRITY_PENALTY
        He pulls instead of lifting, bruising the delicate mesenteric tissue. Damage done.
        -> ALYOSHA_CH3_Mobilization

=== ALYOSHA_CH3_Mobilization ===
    <b>CHAPTER 3 (RIGHT KIDNEY): MOBILIZATION & HILUM EXPOSURE</b>
    <b>INSTRUCTION:</b> "Mobilize right kidney. Dissect perirenal fat and Gerota's fascia. Expose renal hilum: artery, vein, ureter. Structures are small and delicate."
    
    + [He dissects the tissue with meticulous, agonizing slowness.]
        ~ time_taken += 1
        Every movement is a lifetime. He works with a precision born of terror, terrified of causing any more harm than he already is.
        -> ALYOSHA_CH4_Ligation
    + [He imagines Alyosha asking him if he's a "bad man." He knows the answer now.]
        This isn't a bad man. This is something worse. The thought almost makes him drop the forceps.
        -> ALYOSHA_CH4_Ligation
    + [He tears at the fascia with the forceps, a grotesque parody of dissection.]
        ~ integrity_score -= INTEGRITY_PENALTY
        The careful work of anatomy is replaced by a butcher's haste. He exposes the kidney, but at what cost?
        -> ALYOSHA_CH4_Ligation
        
// ... This template continues for all 9 chapters of Alyosha's surgery ...

=== ALYOSHA_CH4_Ligation ===
    <b>CHAPTER 4 (RIGHT KIDNEY): HILAR VESSEL & URETER LIGATION</b>
    <b>INSTRUCTION:</b> "Ligate renal artery, vein, and ureter (right) in sequence. Use fine ligatures. Ensure complete occlusion. Fragile vessels demand perfect technique."
    
    + [His hands, slick with sweat, manage the ligatures with trembling precision.]
        Knot after knot. He feels like he's tying his own noose.
        -> ALYOSHA_CH5_Division
    + [He sees Alyosha's trusting face. The ligature slips. He has to start again.]
        ~ time_taken += 1
        ~ integrity_score -= INTEGRITY_PENALTY
        "Pasha?" The imagined voice makes him flinch. The thread falls away. He has to re-thread the needle, his mind screaming.
        -> ALYOSHA_CH5_Division
    + [He cinches the knots brutally tight, crushing the delicate vessel walls.]
        ~ integrity_score -= INTEGRITY_PENALTY
        Too tight. The tissue bruises under the pressure. Another mark of his failure.
        -> ALYOSHA_CH5_Division

=== ALYOSHA_CH5_Division ===
    <b>CHAPTER 5 (RIGHT KIDNEY): HILAR STRUCTURE DIVISION & KIDNEY REMOVAL</b>
    <b>INSTRUCTION:</b> "Divide ligated structures (right). Excise right kidney. Handle with minimal pressure. Secure for transport."
    
    + [He cuts the vessels and ureter, freeing the kidney.]
        The organ comes loose. Small. Perfect. And stolen.
        -> ALYOSHA_CH6_Prepare_Left
    + [He hesitates, holding the warm organ. This is a part of a child.]
        ~ time_taken += 1
        The weight is unbearable. Not physically, but morally. It's the weight of a soul.
        -> ALYOSHA_CH6_Prepare_Left
    + [He removes the kidney with a single, violent pull.]
        ~ integrity_score -= INTEGRITY_PENALTY
        Get it out. Get it away from him. The movement is jagged, born of self-hatred.
        -> ALYOSHA_CH6_Prepare_Left

=== ALYOSHA_CH6_Prepare_Left ===
    <b>CHAPTER 6: PREPARE FOR LEFT KIDNEY HARVEST</b>
    <b>INSTRUCTION:</b> "Shift focus to left kidney. Procedure identical. Maintain highest level of precision despite duress. Time is a critical factor."
    
    The instruction text blurs. His vision swims. He can't do this again. But he has to.
    + [Force himself to continue.]
        -> ALYOSHA_CH7_Mobilization

=== ALYOSHA_CH7_Mobilization ===
    <b>CHAPTER 7 (LEFT KIDNEY): MOBILIZATION & HILUM EXPOSURE</b>
    <b>INSTRUCTION:</b> "Mobilize left kidney. Expose renal hilum. Recall previous steps. Consistency is key under pressure."
    
    + [He works like an automaton, his mind a million miles away.]
        The body is just meat. The organs are just product. He repeats the mantra until it's almost true.
        -> ALYOSHA_CH8_Ligation
    + [He sees his own reflection in the glistening tissue, and sees a monster.]
        ~ time_taken += 1
        The face staring back isn't his own. It's a hollow-eyed ghoul wearing his skin.
        -> ALYOSHA_CH8_Ligation
    + [He scrapes at the tissue, no longer caring about precision.]
        ~ integrity_score -= INTEGRITY_PENALTY
        Let it be damaged. Let it all be for nothing. A part of him wants to fail.
        -> ALYOSHA_CH8_Ligation

=== ALYOSHA_CH8_Ligation ===
    <b>CHAPTER 8 (LEFT KIDNEY): HILAR VESSEL & URETER LIGATION</b>
    <b>INSTRUCTION:</b> "Ligate renal artery, vein, and ureter (left). Verify each ligature. No room for error with paired organ harvest."
    
    + [He ties the knots, his movements mechanical and empty.]
        He is a machine built for this. A tool of butchery. Oleg was right.
        -> ALYOSHA_CH9_Division
    + [He thinks of Alyosha's parents. Their grief will be endless.]
        ~ time_taken += 1
        He is destroying a family. For money. For a chance to study. The irony is a physical pain.
        -> ALYOSHA_CH9_Division
    + [He pulls the ligatures so tight one of them snaps. He has to use another.]
        ~ integrity_score -= INTEGRITY_PENALTY
        ~ time_taken += 1
        More fumbling. More failure. He is unraveling as surely as the thread in his hands.
        -> ALYOSHA_CH9_Division

=== ALYOSHA_CH9_Division ===
    <b>CHAPTER 9 (LEFT KIDNEY): HILAR STRUCTURE DIVISION & KIDNEY REMOVAL</b>
    <b>INSTRUCTION:</b> "Divide ligated structures (left). Excise left kidney. Confirm both organs harvested and preserved according to protocol."
    
    + [With a final, dead-eyed cut, he removes the second kidney.]
        It's done. The worst thing he will ever do is done.
        -> Alyosha_Harvest_Calculation
    + [He cradles the small organ in his palm, a silent prayer for a soul he has damned.]
        ~ time_taken += 1
        Forgive me, Alyosha. Forgive me. The words are a silent scream in his mind.
        -> Alyosha_Harvest_Calculation
    + [He throws the kidney into the cooler, the sound a final, dull thud of finality.]
        ~ integrity_score -= INTEGRITY_PENALTY
        He feels nothing. A terrifying, absolute void.
        -> Alyosha_Harvest_Calculation

// =========================================================================
// == ALYOSHA'S CALCULATION & AFTERMATH
// =========================================================================

=== Alyosha_Harvest_Calculation ===
    // Calculate the final pay based on performance.
    ~ temp final_value_base = ALYOSHA_BASE_PAY * (integrity_score / 100.0)
    ~ temp penalty_amount = time_taken * TIME_PENALTY_MODIFIER
    ~ final_pay = final_value_base - penalty_amount
    
    // Ensure the value doesn't go below a certain floor (e.g., 20% of base)
    { final_pay < ALYOSHA_BASE_PAY * 0.2:
        ~ final_pay = ALYOSHA_BASE_PAY * 0.2
    }

    // Determine Oleg's reaction based on a combined score.
    { integrity_score - (time_taken * 5) >= 75:
        -> Alyosha_Outcome_Good
    - else:
        { integrity_score - (time_taken * 5) > 40:
            -> Alyosha_Outcome_Bad
        - else:
            -> Alyosha_Outcome_Fail
        }
    }
    
=== Alyosha_Outcome_Good ===
    The organs are perfect. A masterpiece of butchery. He has succeeded. He has damned himself completely.
    ~ promised_pay += final_pay
    * [Continue.] -> Alyosha_Aftermath
    
=== Alyosha_Outcome_Bad ===
    The organs are bruised, nicked. His grief made him clumsy. They are usable, but Oleg will know. He'll know Pavel hesitated.
    ~ promised_pay += final_pay
    * [Continue.] -> Alyosha_Aftermath

=== Alyosha_Outcome_Fail ===
    Unsalvageable. In his horror, he destroyed the very things he was supposed to save. He has killed a child for nothing. The weight of his failure is absolute.
    
    * [He has to try again. The thought is a new circle of hell.]
        ~ integrity_score = 100
        ~ time_taken = 0
        -> ALYOSHA_CH1_Access

=== Alyosha_Aftermath ===
    Pavel does not clean up. He does not wash his hands. He simply stands over the small, violated body.
    His gaze falls on the boy's chest. With a numb, disconnected motion, he cuts away the small lump of the pacemaker. Another trophy for his collection of sorrows.
    ~ has_alyoshas_memento = true
    * [Continue.] -> Harvest_Results_Screen("ALYOSHA", ->)

// =========================================================================
// == END OF ACT 2
// =========================================================================

// =========================================================================
// == ACT 3
// =========================================================================
// This script begins immediately after the completion of Alyosha's surgery
// in the "surgeries.ink" module.

-> Scene_23_The_Stairwell

// =========================================================================
// == SCENE 23: THE FINAL PAYMENT (DECEMBER 30)
// =========================================================================
=== Scene_23_The_Stairwell ===
<b>INT. PAVEL'S APARTMENT BUILDING - STAIRWELL</b>

Oleg walks up the stairs. He stops for a moment, looking at Alyosha's crude chalk drawing of a blue sun on the grimy wall.
His eyes drift down to the grim memorial Pavel has made: the three specimen jars containing Anna's ear, Valera's tattooed skin, and Alyosha's pacemaker, arranged in a line beneath the drawing.
A flicker of something unreadable crosses his face before he continues up the stairs.
* [Cut to: Pavel's apartment.] -> Scene_23_The_Payday

=== Scene_23_The_Payday ===
<b>INT. PAVEL’S APARTMENT - POLAR EVENING (DECEMBER 30)</b>

A sharp RAP on the apartment door.
Pavel doesn't react, a hollowed-out statue in his own squalid museum.
Another RAP, louder, more insistent.
Slowly, like a man sleepwalking, Pavel gets up from his chair.
* [Open the door.] -> Open_For_Oleg

=== Open_For_Oleg ===
OLEG stands there. He's dressed in a slightly better coat, looking almost... content. He carries a heavy-looking [DUFFLE BAG].

OLEG: Student. May I come in? Or do you prefer to conduct business in the hallway?
* [Step back numbly. Let him in.] -> Oleg_Enters

=== Oleg_Enters ===
Oleg enters, heaving the [DUFFLE BAG] onto the small table with a heavy THUD.
OLEG: Well, Pavel. You did it. My niece… she’s recovering. The doctors are optimistic.
{
    - alyosha_surgery_quality == "good":
        OLEG: They say the kidneys were… pristine. Your best work yet, I’d say.
    - else:
        OLEG: I know your hands were shaking, but the organs were viable. It was enough to save her.
}
He unzips the duffle bag slightly, revealing stacks of ĴUBLE BILLS.

OLEG: Three hundred thousand. As promised. For services rendered. For Anna. For Valera. And, of course, for little Alyosha. Payment in full. Consider your tuition debt… settled.

Pavel stares at the money, then at Oleg. His voice is flat, devoid of emotion.
* [Ask about Alyosha's parents...] -> Ask_About_Parents

=== Ask_About_Parents ===
PAVEL MERZLIAKOV: Alyosha’s parents…

OLEG (a flicker of annoyance, quickly suppressed): Ah, yes. Them. An unfortunate necessity. It seems their inconsolable grief made them rather… inquisitive. Asking inconvenient questions. Pointing fingers. Loose ends, Pavel. You know how I feel about loose ends. They had to be silenced. Permanently. A tragedy, of course. But a small price to pay for my niece’s life, and for… discretion.

Pavel is silent, his face a mask of utter desolation.

OLEG (misinterpreting the silence): But don’t trouble yourself over it. You saved my niece. That’s what matters. And for that, I am… grateful. So, we are now concluded. You have your money. You are free to go. Consider your contract… terminated.

* [Find the words. Utter your final curse.] -> The_Final_Words

=== The_Final_Words ===
PAVEL MERZLIAKOV (voice raspy, a whisper filled with hatred): I wish… I wish I’d never met you. You’re a monster, Oleg. You’ve ruined me. You’ve made me… this. Get out. And never let me see your face again.

OLEG (a cold smile): As you wish, student. The feeling, I assure you, is not mutual. You’ve been… remarkably useful. (He glances at his golden watch) If you hurry, you might just catch the last bus. The university, I believe, has a deadline today?

Oleg turns and exits, leaving Pavel alone with the duffle bag full of blood money and the crushing weight of his actions.
Pavel looks at the money, then around his empty, squalid room.
A storm of emotion finally breaks through his numbness – rage, grief, self-loathing.
* [Grab the duffle bag.] -> Grab_The_Bag

=== Grab_The_Bag ===
His hands close around the rough material of the bag. It's heavy with the weight of three souls.
* [Walk out of the apartment.] -> Scene_24_The_Run


// =========================================================================
// == SCENE 24: THE DESPERATE RUN
// =========================================================================
=== Scene_24_The_Run ===
<b>EXT. MAIN STREET - CONTINUOUS</b>

Pavel sprints down the desolate Main Street, the duffle bag a dead weight. In the distance, the BUS STOP. He sees the flickering taillights of a BUS pulling away.
* [SCREAM] -> Chase_The_Bus

=== Chase_The_Bus ===
PAVEL MERZLIAKOV (a raw, desperate scream): NO! WAIT! PLEASE!
He starts sprinting, a man possessed by furies. The world around him seems to warp and distort.
-> Run_Loop

=== Run_Loop ===
{ run_clicks < RUN_TARGET:
    + [Run harder. Pound the pavement.]
        ~ run_clicks += 1
        {
          - run_clicks == 1:
              The frozen air stings his lungs. He's wearing only a turtleneck, the cold a brutal shock against his skin.
          - run_clicks == 2:
              ANNA (V.O., a distorted whisper): ...running from me, handsome? You can't run from this...
          - run_clicks == 3:
              The icy pavement feels like it's trying to grab his ankles, to pull him down into the frozen filth.
          - run_clicks == 4:
              VALERA (V.O., a gravelly sigh): This ain't you, Pasha... this ain't the way... a cornered dog just bites...
          - run_clicks == 5:
              The edges of his vision blur with tears of rage and exertion, the streetlights smearing into long, accusatory streaks.
          - run_clicks == 6:
              ALYOSHA (V.O., a child's innocent question): Are you a bad man, Pasha? Why are you running?
          - run_clicks == 7:
              The weight of the duffle bag feels like it's pulling him down into the earth, each bill a lead weight.
          - else:
              His footsteps echo in the empty street. A desperate, lonely sound against the howling wind.
        }
        -> Run_Loop
- else:
    The bus disappears into the polar night. Pavel stumbles to a halt, gasping for air, his chest heaving.
    * [Look towards the university.] -> Scene_24a_University_Approach
}

// =========================================================================
// == SCENE 24a: THE FINAL APPROACH
// =========================================================================
=== Scene_24a_University_Approach ===
He stands there in the biting wind, shivering, clad only in his thin turtleneck. The university looms ahead, a cold, indifferent monolith.
He looks at the duffle bag in his hand, then at the building. A desperate, wild look enters his eyes. There's only one place left to go.
* [Ascend the wide, snow-dusted steps.] -> Scene_25_University_Confrontation

// =========================================================================
// == SCENE 25: THE DEADLINE
// =========================================================================
=== Scene_25_University_Confrontation ===
<b>INT. UNIVERSITY ENTRANCE HALL - CONTINUOUS</b>

Pavel bursts into the vast, cold, nearly empty entrance hall. The uniformed GUARD is at his worn desk, looking bored. The TUITION DEADLINE notice glares.
* [Slam the duffle bag on the desk.] -> Demand_Entry

=== Demand_Entry ===
PAVEL MERZLIAKOV (voice hoarse, frantic): There! Your fucking tuition! Three hundred thousand! All of it! In cash! Now let me in! I need to register!

The GUARD looks up slowly, startled. He glances at a clock on the wall.

UNIVERSITY GUARD (voice flat, indifferent): Apologies, citizen. The bursar’s office closed at 18:00. The deadline for tuition payment was… three minutes ago. You’ll have to come back next year.

* [Next year? NEXT YEAR?!] -> Laugh_In_Despair

=== Laugh_In_Despair ===
PAVEL MERZLIAKOV (a strangled, uncomprehending laugh bubbles up): Next year…? Next… August? Are you fucking kidding me?! I CAN’T SURVIVE ANOTHER YEAR IN THIS FROZEN, GODDAMN HELL!

UNIVERSITY GUARD (shrugs): University policy. Nothing I can do about it. Perhaps try an online appeal.

Pavel snaps. With a guttural ROAR, he grabs the heavy [DUFFLE BAG OF MONEY] and swings it.
* [Swing the bag.] -> Beat_The_Guard_Loop

=== Beat_The_Guard_Loop ===
{ beat_guard_count < BEAT_GUARD_TARGET:
    + [YOU IGNORANT... COMPLICIT... FUCKING... FUCK!]
        ~ beat_guard_count += 1
        {
            - beat_guard_count == 1:
                He brings the bag down hard. The guard grunts, surprised, chair scraping back as he tries to stand.
            - beat_guard_count == 2:
                Another swing. For Anna. The sound is a wet crack against the man's skull.
            - beat_guard_count == 3:
                For Valera. A stack of bills bursts from the bag, fluttering down like dead leaves.
            - beat_guard_count == 4:
                For Alyosha. The guard makes a choked, gurgling sound, slumping forward onto his desk.
            - else:
                For himself. For the monster he's become. A final, sickening thud as the guard's head hits the floor.
        }
        -> Beat_The_Guard_Loop
- else:
    The guard lies still in a halo of blood money. Bills – Ĵ5,000 notes – are scattered over the floor like grotesque confetti.
    Pavel stands over him, panting, chest heaving. The fury is spent, replaced by a vast, echoing emptiness.
    * [Put down the bag of blood money.] -> Leave_The_Bag
}

=== Leave_The_Bag ===
He lets the duffle bag drop to the floor amongst the scattered bills. It's just paper now. Worthless.
* [Turn away from the carnage.] -> Leave_The_University

=== Leave_The_University ===
He turns his back on the unconscious guard and the money that cost him everything.
* [Walk out of the building.] -> Fade_To_Police_Station

=== Fade_To_Police_Station ===
FADE TO BLACK.
-> Scene_26_Police_Station


// =========================================================================
// == SCENE 26: THE CONFESSION
// =========================================================================
=== Scene_26_Police_Station ===
<b>INT. POLICE STATION - LATER</b>

SOUND of muffled, off-key New Year's carols, a pathetic attempt at festivity.
Pavel stumbles into the dimly lit, surprisingly grimy POLICE STATION. It reeks of stale cigarettes and cheap alcohol. A string of pathetic, blinking Christmas lights hangs crookedly over a notice board, some bulbs already dead. The few cops milling about are red-faced and loud, clearly celebrating the end of the year early.
* [Look around the grimy station.] -> Approach_Desk

=== Approach_Desk ===
The STONER POLICEWOMAN, Lena, is slumped at a reception desk, idly flipping through a magazine, a half-empty bottle of something illicit peeking from under her desk.
* [Approach the slumped officer.] -> Confess_To_Lena

=== Confess_To_Lena ===
She looks up, annoyed at the intrusion.
STONER POLICEWOMAN (slurring slightly): Station’s closed for… public holidays. Go home. Sleep it off. Whatever "it" is.

* [Confess.]
    PAVEL MERZLIAKOV (voice raw, broken): I need to confess. Murder. Multiple murders.
    -> Lena_Reacts

=== Lena_Reacts ===
The Stoner Policewoman actually focuses for a moment, a flicker of something – surprise? boredom? – in her bloodshot eyes. She sighs dramatically.
STONER POLICEWOMAN: Oh, for fuck's sake. Another holiday hero. Fine. Vladimir! Got a live one!
She hauls herself up and gestures vaguely down a corridor.
* [Follow her.] -> Follow_Lena_Corridor

=== Follow_Lena_Corridor ===
As Pavel follows, his eyes, now accustomed to the dim light, spot a heavy-duty [GUN SAFE] against one wall. Its lock is a sturdy-looking but old, Soviet-era model, caked in rust and grime.
She shoves open a door to a small, cluttered office.
* [Enter the office.] -> Meet_Vladimir

=== Meet_Vladimir ===
OFFICER VLADIMIR sits at a desk, visibly drunk, his face flushed. A half-eaten, congealed takeaway container sits in front of him, next to a bottle of cheap vodka.
VLADIMIR (annoyed): What is it now, Lena? Can’t you see I’m in the middle of… important paperwork? And celebrating the impending glorious New Year?

STONER POLICEWOMAN: Says he wants to confess to murder. Lots of ‘em. Says Oleg’s involved. Figured you’d want to… handle it. Personally.

Vladimir’s drunken amusement vanishes at the mention of Oleg. He straightens up slightly. He waves Lena out. She shrugs and leaves, probably back to her bottle.

VLADIMIR (slurring): Alright, son. Sit down. Not there, that chair’s… compromised. Right. Oleg, you say? What exactly are you alleging? And make it quick, the New Year’s fireworks are about to start in my head.

* [Tell him everything.] -> The_Accusation

=== The_Accusation ===
PAVEL MERZLIAKOV: I killed Alyosha. The neighbor’s kid. And Valera, my friend. And Anna… I harvested their organs. For Oleg. He made me.
* [Watch him, waiting for a reaction.] -> Vladimir_Response

=== Vladimir_Response ===
Vladimir listens, his expression carefully neutral. He takes a slow swig from his vodka bottle, then wipes his mouth.
VLADIMIR: Heavy accusations, son. Very heavy. Oleg… he’s a war hero. A businessman. Contributes to the… Policeman’s Benevolent Fund. You understand? Sometimes… people get confused. Especially this time of year. Polar night plays tricks on the mind. Maybe you just… imagined all this?

Pavel stares, the horrifying realization of their complete complicity crashing down on him.
* [Imagined?] -> Monologue_Part_1

=== Monologue_Part_1 ===
PAVEL MERZLIAKOV (a choked whisper): Imagined?
* [Imagined?!] -> Monologue_Part_2

=== Monologue_Part_2 ===
PAVEL MERZLIAKOV (building to a roar): Imagined?! You think this is a fucking dream?! I have their blood on my hands! Their faces… they never leave me! And you… you sit there, drunk, protecting him! Protecting the monsters!
* [He's on his feet now, voice cracking with fury.] -> Monologue_Part_3

=== Monologue_Part_3 ===
PAVEL MERZLIAKOV: This whole damn city… it’s a slaughterhouse! And you! You’re the butchers in uniform! Oleg, Slimy Sasha, all those things that came back from your pointless wars, your "special operations," pardoned from prisons to become the new fucking elites! Killing, raping, dismembering… it’s just Tuesday here! And you call it “city maintenance”!
* [He gestures wildly, a mad prophet.] -> Monologue_Part_4

=== Monologue_Part_4 ===
PAVEL MERZLIAKOV: This Polar Dark… it’s not weather, is it? It’s a goddamn license! A fucking HORRORSHOW every night, and you sweep the bodies under the dirty snow and call it "order"! Oleg is a predator, yes! A wolf! But YOU!
* [He points a trembling finger at Vladimir.] -> Monologue_Part_5

=== Monologue_Part_5 ===
PAVEL MERZLIAKOV: You’re the fucking zookeepers who unlock the cages and sell tickets to the carnage! You have a choice! A duty! And you choose this! You’re worse than him! You’re all… FILTHY, CORRUPT PIGS!
-> Vladimir_Reacts_To_Monologue

=== Vladimir_Reacts_To_Monologue ===
Vladimir, startled by the ferocity, pushes his chair back, fumbling for his sidearm. Other COPS, hearing the commotion, start to appear at the doorway, drunk but alarmed.
VLADIMIR: Now, now, son, calm down! You’re hysterical! That's enough!

But Pavel is beyond reason. He sees the GUN SAFE. His eyes lock onto it. He has to get to it, past the drunken, fumbling Vladimir.
* [Shove past the officer. Go for the safe.] -> Crack_The_Safe_1

=== Crack_The_Safe_1 ===
With a desperate, inhuman cry, he shoves Vladimir's chair, sending the drunken cop sprawling. He lunges for the gun safe. He pulls out [THE WASP/PIN-DRIVER]. The lock is old, shoddy Soviet engineering. Valera's words echo in his mind. *Simple. Brutal. Effective.*
* [Place the Guide Sleeve over the shabby lock.] -> Crack_The_Safe_2

=== Crack_The_Safe_2 ===
The oily steel sleeve fits snugly over the lock's face. *It holds steady, keeps everything lined up, no slipping.*
* [Slide the Driver Pin into the sleeve, its tip kissing the keyhole.] -> Crack_The_Safe_3

=== Crack_The_Safe_3 ===
The pin is ready. The messenger. *Ready to deliver the bad news directly to the lock's guts.*
* [Ready the Impact Hammer. It feels heavy. The fist.] -> Crack_The_Safe_Loop

=== Crack_The_Safe_Loop ===
{ gun_safe_hits < GUN_SAFE_TARGET:
    + [WHACK the pin with brutal force!]
        ~ gun_safe_hits += 1
        A loud CRACK echoes as the hammer strikes the pin. The old metal groans. The cops are shouting now, fumbling for their own weapons, their reactions slow and clumsy.
        -> Crack_The_Safe_Loop
- else:
    The lock SNAPS. Pavel yanks the door open, grabs a [PUMP-ACTION SHOTGUN] and shoves shells into it.
    * [RACK THE SHOTGUN.] -> Scene_27_The_Massacre
}

// =========================================================================
// == SCENE 27: THE MASSACRE
// =========================================================================
=== Scene_27_The_Massacre ===
PAVEL MERZLIAKOV (screaming, tears of rage and madness streaming down his face): TRASH COPS, FUCKING PIGS! YOU’RE ALL MONSTERS! YOU LET THIS HAPPEN!
-> Massacre_Loop

=== Massacre_Loop ===
{
- cops_shot == 0:
    * [Shoot Vladimir through the chest.]
        ~ cops_shot += 1
        He opens fire. Vladimir, still scrambling on the floor, takes the first blast to the chest. The room erupts into brutal, close-quarters chaos.
        -> Massacre_Loop
- cops_shot == 1:
    * [Blow the leg off the cop in the doorway.]
        ~ cops_shot += 1
        He pumps the shotgun. An officer in the doorway, trying to draw his pistol from its holster, stumbles back as his leg explodes in a spray of red.
        -> Massacre_Loop
- cops_shot == 2:
    * [Shatter the laughing cop's shoulder.]
        ~ cops_shot += 1
        He racks the slide again. Another cop, who had been laughing loudly just moments before, takes a blast to the shoulder, shattering the bottle of vodka he was holding. He screams, falling back into the corridor.
        -> Massacre_Loop
- cops_shot == 3:
    * [Shred the cop hiding behind the desk.]
        ~ cops_shot += 1
        A third cop tries to take cover behind a flimsy desk. The shotgun pellets tear through it like paper, and he collapses with a cry.
        -> Massacre_Loop
- cops_shot == 4:
    * [Fire blindly into the corridor.]
        ~ cops_shot += 1
        He turns, firing blindly into the corridor. A scream, then the sound of a body hitting the floor.
        -> Massacre_Loop
- cops_shot == 5:
    * [Gut the cop who fired back.]
        ~ cops_shot += 1
        Another officer fires back, his shot going wide and shattering a window, letting in the freezing wind. Pavel's return fire is more accurate, taking the man in the gut.
        -> Massacre_Loop
- cops_shot == 6:
    * [Execute the frozen young cop.]
        ~ cops_shot += 1
        A young cop, barely older than Pavel, freezes in terror, hands half-raised. Pavel doesn't hesitate.
        -> Massacre_Loop
- cops_shot == 7:
    * [Fire into the smoke.]
        ~ cops_shot += 1
        He fires into the smoke-filled room, hitting someone he can't even clearly see. He doesn't care.
        -> Massacre_Loop
- cops_shot == 8:
    * [Destroy the lights. Plunge them into darkness.]
        ~ cops_shot += 1
        Another blast takes out the pathetic Christmas lights, plunging the corridor into strobing darkness and chaos.
        -> Massacre_Loop
- cops_shot == 9:
    * [Blow Lena's face off.]
        ~ cops_shot += 1
        Lena, the Stoner Policewoman, peeks out from behind the reception desk. Her eyes are wide with shock, not just intoxication. Pavel turns the shotgun on her. A final flash of gunfire. An explosion of pent-up horror and despair.
        -> Massacre_Loop
- else:
    -> Massacre_Aftermath
}

=== Massacre_Aftermath ===
The shotgun clicks empty. Silence, filled only by the ringing in Pavel's ears and the pained groans of the dying.
* [Fade to black.] -> Scene_28_Epilogue_Start

// =========================================================================
// == SCENE 28: EPILOGUE (JANUARY 17)
// =========================================================================
=== Scene_28_Epilogue_Start ===
<b>EXT. UNIVERSITY BUILDING - SUNRISE (JANUARY 17)</b>

SOUND of gentle wind, a stark contrast to the previous chaos.
A cold, weak SUNRISE bleeds across the frozen horizon.
TONS of STUDY PAPERS are caught by the wind, shimmering and dancing like macabre snow around the main entrance of the University.
The MOTION IS FROZEN.
* [Fly through the blizzard of paper.] -> Epilogue_Paper_Blizzard

=== Epilogue_Paper_Blizzard ===
The camera flies slowly through the airborne papers, which hang suspended in the pale light. They were once a symbol of hope. Now, just litter.
* [Look towards the students.] -> Epilogue_Students

=== Epilogue_Students ===
We see PAVEL'S FORMER CLASSMATES caught mid-celebration, throwing their study notes into the air, cheering, laughing, having just passed their winter exams. Their faces are bright with relief and future promise.
* [Pull the camera back.] -> Epilogue_Pull_Back

=== Epilogue_Pull_Back ===
The camera pulls back further, further, the celebrating students shrinking, the frozen papers becoming a storm...
* [Fly through the grimy, barred window.] -> Epilogue_Prison_Bus

=== Epilogue_Prison_Bus ===
...and then it flies through the GRIMY, BARRED WINDOW of a PRISON BUS, moving slowly along a snow-choked road.
Inside, PAVEL MERZLIAKOV sits slumped against the window, his face bruised, his eyes empty, staring out at his former classmates, at the life he will never have.
The rising sun offers no warmth, only illuminates the endless, frozen waste of his future.
* [FADE TO BLACK.] -> End_Game

=== End_Game ===
FADE TO BLACK.

-> END