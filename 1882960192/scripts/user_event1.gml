// user_event1.gml - codecs

var opp_url = codec_target.url;
// Speaker IDs: 0 = Azure, 1 = Cinna, 2 = BlueyBot, 3 = Mozza, 4 = Troops, 5 = Fowle, 6 = Tripp

/*
EXPRESSION NUMBER GUIDE:
Azure: 	0 = Neutral; 1 = Thoughtful; 2 = Shrugging smugly; 3 = Crossed arms skeptically; 4 = Furrowed brows, could be mad/determined/ready; 5 = Confident pumping fist;
		6 = Arms behind head with closed eyes, unconcerned; 7 = Shocked look; 8 = Slouched, sweat drop, tired; 9 = Also slouched, but with a small smile.
		
Cinna:	0 = Neutral; 1 = Thoughtful; 2 = Winking cheerfully; 3 = Pointing while smiling; 4 = Pumped fists, could be mad/determined/ready; 5 = "Silly me!"; 6 = Excited;
		7 = Slouched, disappointed; 8 = Leaning back, "damage".
		
BBot:	0 = Neutral; 1 = Happy; 2 = Skeptical; 3 = Mad; 4 = Turned off.

Fowle:	0 = Neutral; 1 = Thoughtful; 2 = Happy/explaining; 3 = Lowered head with closed eyes; 4 = Unsure, sweat drop.

Tripp:	0 = Neutral; 1 = Excited/happy; 2 = Surprised; 3 = Thoughtful; 4 = Crossed arms with a serious face; 5 = Determined/mad.

Troops: 0 = Neutral; 1 = Happy; 2 = Surprised; 3 = Slouched, sad/disappointed; 4 = Determined; 5 = Hiding inside shell.

Mozza:	0 = Neutral; 1 = Surprised.
*/

var AZU = 0; var CIN = 1; var BOT = 2; var MOZ = 3; var TRO = 4; var FWL = 5; var TRI = 6;

// mirror match
if (opp_url == url) {	//Guide: [Speaker ID, expression number, "Insert text here"] | are line-breaks. Sometimes there are long spaces to evoke beats.
    codec_dialogue = [
			[AZU, 7, "What in the world... |Is that me?"],
			[CIN, 4, "Whoa. He looks, like, |IDENTICAL to you, Azu."],
			[TRI, 3, "Maybe it's a hologram?"],
			[FWL, 0, "Definitely not.   |He's too life-like to |resemble a hologram."],
			[FWL, 1, "He also seems to have a |Multi-Rod of his own."],
			[CIN, 1, "And there's only two of it;   |the OG that Azu has... and |the dupe you made for me."],
			[TRI, 2, "So it IS another Azu??"],
			[BOT, 0, "       azure 2|      |   electric bababooey"],
			[AZU, 3, "Well...    |He's doing a better job at |copying me than BBot."],
			[CIN, 7, "Why don't I ever get |my own copycats? |So unfair..."],
			[TRI, 3, "Is that really a thing you'd|ask for...?"],
			[BOT, 0, "i will be cinnabot if |you want."],
			[CIN, 1, "..."],
			[AZU, 8, "(...Oh no, she's actually |considering it...)"],
			[FWL, 1, "In any case, you should |be aware of your own |tricks, Azure."],
			[TRI, 1, "Yeah! Don't let this |impostor get you!"],
			[CIN, 2, "And if you let him beat you |up, I'LL do it for you!"],
			[AZU, 0, "...Copy that."],
    ];
} else
    // Big switch for everyone else
switch (opp_url) {

    // base game characters
    case 2: // Zetterburn
        codec_dialogue = [
            [CIN, 4, "Oh no, that lion's mane is|on fire! Azu, you gotta help|him out!"],
            [AZU, 1, "...                  |He looks fine if you ask |me."],
            [AZU, 6, "Also, I don't have a Fire |Extinguisher Mode on my |Multi-Rod."],
            [CIN, 1, "Mm... Yeah, I guess he |looks alright.         |...What's his deal anyway?"],
            [FWL, 0, "That is Zetterburn. |He's the general of the |Fire Empire's army."],
            [FWL, 2, "The fire on his mane is |just a manifestation of his |fire powers. Don't worry."],
            [CIN, 0, "Oh..."],
            [FWL, 0, "His father was the emperor |of the Firelands, until his |untimely assassination."],
            [AZU, 1, "...Ouch. No wonder he looks |so...           |hot-headed."],
            [FWL, 3, "His tale is a tragic one |indeed, but save the |sympathies for later."],
            [FWL, 0, "Zetter is a relentless |fighter, even more so when |he lights you on fire."],
			[AZU, 3, "I figured."],
			[FWL, 1, "When he strikes ignited |foes with strong blows,"],
			[FWL, 1, "he can 'absorb' the fire, |increasing the strength |of his attack."],
			[BOT, 0, "consoom"],
            [AZU, 2, "So... don't catch fire.       |Noted."],
            [CIN, 1, "I just had a thought..."],
            [CIN, 3, "If we doused him in water,"],
            [CIN, 5, "would he become bald?"],
            [FWL, 3, "..."],
            [AZU, 8, "..."],
            [AZU, 9, "......."]					//holding back laughter from imagining bald zetterburn
        ];
    break;
	
    case 3: // Orcane
        codec_dialogue = [
            [AZU, 0, "...Looks like a dolphin."],
            [CIN, 3, "Pfft. Silly Azu, dolphins |don't have paws. |That's a blue dog!"],
            [AZU, 3, "That definitely isn't a dog |either."],
            [BOT, 0, "orcane"],
            [AZU, 0, "Nor a cane. |                   |     ...what's a cane?"],
            [TRI, 3, "Er, that's his name.    |Orcane."],
            [AZU, 1, "...I GUESS he looks |like an orca?"],
            [TRI, 0, "Orcane's a weird fella. |He hangs out at |the Water Town."],
			[TRI, 2, "The locals like him a ton. |The Water Trade Company, |not so much, though."],
			[AZU, 0, "Water Trade Company?"],
			[FWL, 0, "The local shipping |corporation of Aether. Quite |the money lovers, though."],
			[FWL, 2, "The company underpays its |workers, so Orcane robs |them to give to the people."],
			[AZU, 2, "Aw. |I'm already a big fan |of him now."],
			[CIN, 2, "I liked him from the start. |He's cute!"],
            [FWL, 1, "He's quite the trickster in |combat, though."],
			[FWL, 0, "Watch out for the puddles |he leaves behind. He can do |all kinds of things with it."],
            [AZU, 0, "Like...?"],
            [FWL, 0, "When he stands on it, |he can use it to enhance his |stronger attacks."],
			[FWL, 0, "He can also 'detonate' it as |a remote bubble trap, and |even teleport to it."],
            [BOT, 0, "    |    Buble"],
            [AZU, 4, "...I guess that means|I should avoid going |near puddles."],
			[TRI, 1, "Or unguarded sinks."],
			[AZU, 8, "Are sinks ever |guarded?"]
        ];
    break;
	
    case 4: // Wrastor
        codec_dialogue = [
            [AZU, 0, "The bird man has a cool|scarf."],
            [CIN, 3, "True. |You should trade yours|with his, Azu."],
            [AZU, 3, "No."],
            [CIN, 7, "Fine."],
            [TRI, 0, "Oh hey, you're fighting |Wrastor now?"],
			[AZU, 1, "What's his story?"],
            [TRI, 0, "He's the most skilled |pilot of the Air Armada. |A total showoff, though."],
            [TRI, 1, "He can zip and zoom across |the air really fast! I wish |my wings could do that..."],
			[FWL, 3, "Well, he has natural hollow |bones and can summon wind |currents at will."],
			[FWL, 0, "So, of course he can 'zip |and zoom' like that."],
            [TRI, 2, "R-right... I mean, the |backpack wings you built me |are still rad, of course..."],
			[FWL, 2, "Why, you're welcome, |little brother."],
            [CIN, 1, "Well, if he's got the bones |of a bird, he should be light |to launch, right?"],
			[FWL, 0, "Well, yeah. |'Slong you don't get yourself |caught in his aerial rushes."],
            [BOT, 3, "he sucks. |i don't like him."],	
            [AZU, 0, "...Huh.|Any reason why?"],
            [BOT, 0, "no"],	
            [AZU, 0, "...Fair enough."]
        ];
    break;
	
    case 5: // Kragg
        codec_dialogue = [
            [BOT, 0, "kragg"],
            [AZU, 0, "That's a huge beetle."],
            [CIN, 4, "It's a beetle?!      |I thought it was a |living boulder..."],
            [BOT, 0, "kragg"],
            [AZU, 0, "What's the deal with |Craig?"],
            [BOT, 0, "kragg         |                   | he protects the rock wall"],
            [BOT, 0, "he picks up boulders |with relative ease"],
            [BOT, 0, "makes chucking rocks |seem such a breeze"],
			[FWL, 4, "...Yeah, that about sums it |up."],
            [TRI, 3, "I didn't know you |were a poet, BBot."],
            [AZU, 3, "He isn't."],
            [BOT, 0, "kragg"],
        ];
    break;
	
    case 6: // Forsburn
        codec_dialogue = [
            [AZU, 7, "*cough* *hack* Bleh, this |guy is ALL smoke! Can't see |or breathe a thing..."],
            [FWL, 1, "Looks like you're fighting |Forsburn today."],
            [CIN, 1, "Burn... Hey, isn't that |lion from before also |named Somethingburn?"],
            [FWL, 2, "Indeed.    |As a matter of fact, |they are brothers."],
			[TRI, 2, "Eh? |He doesn't look like a lion, |though."],
			[FWL, 0, "Forsburn served the |Firelands as a spy, until |their father was killed."],
            [FWL, 3, "Fors was framed for it, as |they found a dagger similar |to the one he wields."],
			[CIN, 7, "That's horrible..."],
			[FWL, 0, "Sadly, Zetter didn't listen, |and Fors ran away, finding |refuge in the Smoke Clan."],
            [TRI, 4, "That's rough... |Can't say I blame him for |disappearing."],
            [AZU, 6, "...Hope he and Zetter get|themselves sorted out |eventually, though."],			
            [CIN, 2, "Yeah! Siblings are stronger|when they're together!|Right, Azu?"],
            [AZU, 8, "...Something like that, yeah."],
			[TRI, 1, "Yeah! |Fowle and I are |unstoppable!"],
			[FWL, 2, "Hehe. We are, aren't we?"],
			[FWL, 0, "Anyway, Fors's time in the |Smoke Clan taught him many |devious tricks."],
			[FWL, 0, "The smoke he puts out can |hide himself from view, and |be used to create clones."],
			[BOT, 0, "my own clone! |  now neither of us will be"],
			[BOT, 4, "         |        |         |"], //he got turned off
			[FWL, 0, "...ANYWAY, he can also inhale |the smoke to let out a |wide, powerful explosion."],
            [AZU, 0, "Sounds like a fast way |to catch a lung disease."],
            [CIN, 1, "But you can just blow the|smoke away, right?"],
            [FWL, 0, "You can. |But most importantly, |keep your eyes open, Azure."],
			[AZU, 7, "...I'll try.       | *cough* *cough* *cough* |    *cough* *hack*"]
        ];
    break;
	
    case 7: // Maypul
        codec_dialogue = [
            [AZU, 1, "Is that a ferret?"],
            [CIN, 3, "No way, that's a raccoon |tail."],
            [AZU, 0, "You got any idea, |Fowle?"],
            [FWL, 1, "Nope, biology is not my area |of expertise. Plus, Aether's |got a ton of weird animals."],
            [FWL, 0, "But I do know that |she's named Maypul."],
            [CIN, 4, "It's a she?!"],
            [FWL, 0, "She's the self-proclaimed |guardian of the Aetherian |Forest."],
            [FWL, 0, "She's very attuned to plant |life. Her best friend is a |carnivorous plant named Lily."],
			[AZU, 1, "Oh, that's what that thing |she plants is...    |It's kind of cute."],
			[FWL, 0, "Don't underestimate her, |though. Maypul's a super agile |fighter."],
            [FWL, 2, "She can also inflict a 'mark' |on you that lets her |ensnare you with vines."],
			[FWL, 2, "On top of that, she can use |a vine to pull herself toward |you when you're marked."],
            [AZU, 2, "...the name checks out."],
            [CIN, 4, "But is it a ferret |or a raccoon?!"],
            [FWL, 4, "....."],
			[FWL, 3, "Yes."]
        ];
    break;
	
    case 8: // Absa
        codec_dialogue = [
            [AZU, 1, "It looks like it wants |to rain..."],
            [CIN, 0, "...But there's no rain. |Just thunder. And a very |tuff-looking goat lady."],
            [FWL, 0, "That's Absa. She's an |engineer for the Air Elders |in the Archai Mountains."],
            [FWL, 1, "She studied the power of |lightning to create a storm |barricade to hide her home."],
            [FWL, 2, "And of course, she can also |use said lightning powers |for combat."],
            [AZU, 8, "...Ah. So this isn't just an |average storm... |it's a death threat."],
            [CIN, 4, "Yoiks. Good thing you |have the Umbrella Mode..."],
            [AZU, 3, "I'm not sure how useful an |umbrella in a thunderstorm |with no rain is."],
			[TRI, 3, "You could hit the |goat girl with it."],
			[AZU, 6, "...Well, yeah."],
			[FWL, 0, "Anyway, watch out for the |clouds she leaves hanging |around the place."],
            [FWL, 0, "She can detonate them |remotely with lightning |bursts."],
            [FWL, 1, "And avoid her aerial kicks. |Her hooves won't only shock |you but launch you far."],
			[AZU, 8, "I guess it shouldn't be |'shocking' that a goat |would have deadly kicks..."]
        ];
    break;
	
    case 9: // Etalus
        codec_dialogue = [
            [CIN, 4, "Fluffy..."],
            [AZU, 6, "No, Cinna, we are not |going to pet the giant |armored polar bear."],
            [CIN, 7, "Phooey... |You're so boring, Azu."],
            [AZU, 1, "What's the lore on |this guy?"],
            [FWL, 0, "That's Etalus. The last |member of the Harbor Guard |from the Ice Barrens."],
			[FWL, 2, "He fought off a dark force |called the Black Ice to |protect his homeland."],
            [AZU, 2, "This guy must hate iced |soda."],
			[FWL, 0, "Be wary of the ground. He |can use his breath and icicles |to cover the ground in ice."],
            [FWL, 1, "He can also armor himself |with the ice. He can tank |hits like it's nothing with it."],
            [BOT, 0, "and he can slide |     and go         |zooo   ooooooom"],
            [CIN, 0, "Zoo-Oom?"],
            [BOT, 3, "the letters are blocking |my antenna |grrr    rrrr"],
            [AZU, 3, "What."],
        ];
    break;
	
    case 10: // Ori & Sein
        codec_dialogue = [
			[CIN, 3, "Aww, look at the little |white cat! |It's so cute!"],
			[AZU, 1, "Looks more like a rat."],
			[CIN, 4, "No way, that face is |definitely a cat's...!"],
			[CIN, 1, "Wait, what's that thing |floating around it?"],
			[AZU, 0, "A non-descript flying ball |of light?"],
			[CIN, 4, "No way, it has got to |be a fairy!"],
			[AZU, 8, "...We are NOT having this |debate right now."],	
			[TRI, 1, "That's Ori! He's a Forest |Spirit. And the 'ball of light'|is Sein!"],
            [TRI, 0, "They're from Nibel, a magic |forest. It's been dying, so |they're working to save it."],
			[CIN, 3, "So they're heroes... |And best friends!"],
			[AZU, 1, "What's their deal in |a fight?"],
			[TRI, 0, "Ori is super light and really|fast. Before you know it, |they'll be zooming at you!"],
			[TRI, 0, "Sein can shoot light at you |while Ori beats you up, and |power their attacks."],
			[AZU, 6, "They'll just gang up on me |then? Talk about a cheap |shot."],
            [TRI, 0, "Ori can also use a trick |called 'Bash'."],
			[AZU, 1, "Bash?"],
			[TRI, 3, "It lets 'em grab stuff you |threw at them to send |it right back at you."],
			[TRI, 0, "But Ori can also use |it to launch THEMSELF |at you."],
			[CIN, 1, "So whatever you throw out |can become, like, a |springboard for them?"],
			[AZU, 6, "It's like the saying goes..."],
			[AZU, 2, "One man's projectile      |is another's trampoline."],
			[TRI, 3, "...Whoa.     |That's kinda deep."],
			[CIN, 4, "Who said that?"],
			[AZU, 0, "Me.                  |I just made it up."],
			];
    break;
	
	case 11: // Ranno
			codec_dialogue = [
				[CIN, 0, "That frog's wearing pants."],
				[AZU, 6, "Good for him, I guess."],
				[TRI, 1, "Oh hey, you're fighting |Ranno!"],
				[TRI, 0, "He used to be a mean |fighter, but... well, he still |is. But he's also a pacifist."],
				[AZU, 3, "Is he? He looks as ready to |deck me as everyone else |I met around here."],
				[TRI, 3, "...Myeah, it's kinda weird. |Even so, he's no slouch."],
				[TRI, 0, "He's got legs for days, and |poison powers with which he |can make throwing darts."],
				[TRI, 5, "He can also use his tongue |to gobble you up and spit |you into a bubble trap."],
				[BOT, 0, "          |          Buble    |           "],
				[CIN, 8, "NOOOO! |Not the bubble!"],
				[AZU, 7, "... |I was more concerned |about the tongue."]
			];
    break;
	
    case 12: // Clairen
        codec_dialogue = [
            [AZU, 1, "That sword looks|really cool..."],
			[CIN, 1, "What do you think would|happen if you scanned it|with the Multi-Rod?"],
            [AZU, 0, "Well... It'd turn|into Plasma Sword Mode,        |I think."],
            [FWL, 3, "Be it as it may, you're |definitely not gonna be able |to test that theory easily."],
			[FWL, 2, "Clairen is from a dystopian |future Aether taken over |by the Fire Empire."],
			[FWL, 0, "The new fire emperor is |immortal, so she returns to |a time he's, um, killable."],
			[CIN, 4, "Woah. |Time travel? That's wild."],
            [TRI, 1, "So cool... |You should make a sword |like hers, one day, Bro!"],
			[FWL, 3, "...I'd rather not use my |skills to become a |high tech blacksmith."],
			[TRI, 4, "Boooring..."],
			[FWL, 0, "Anyway, watch out for |Clairen's sword. Its tip can |stun anyone it strikes."],
			[FWL, 0, "Because of that, she relies |on spacing her strikes to |hit you from a distance."],
			[FWL, 1, "She can also call a force |field that eats projectiles |inside, and reflects outside."],
			[FWL, 2, "So, maybe don't rely too |much on Power Staff |shots."],
			[CIN, 4, "What?! |That's cheating!"],
			[AZU, 4, "Yeah. |Why can't she just live with|a parry like the rest of us?"],
            [FWL, 3, "To be fair, she doesn't have|anything to throw out.|So she gets a bit of leeway."]
        ];
    break;
	
    case 13: // Sylvanos
        codec_dialogue = [
			[CIN, 8, "I don't like the way |that big wolf looks..."],
            [AZU, 1, "I imagine it has |something to do with all |this grass over the place."],
            [FWL, 0, "That's Sylvanos. He's the |god of the element of |Earth on Aether."],
			[CIN, 4, "A GOD?! |Like, Zeus and Poseidon |god?!"],
			[AZU, 0, "Should I, like, |pray or something?"],
            [FWL, 4, "You could try, but you'd |probably be screwed |either way..."],
            [FWL, 3, "He's incredibly mad at the |Firelanders for burning the |Aetherian Forest..."],
            [FWL, 0, "...and his response to deal |with that is engulfing the |world in a vast forest."],
            [FWL, 4, "I can't imagine him being |much kinder to otherworldly |interlopers like ourselves."],
			[AZU, 1, "...Dang. |I mean, I kinda get it. But, |well, it's overkill."],
            [FWL, 0, "Sylvanos dwells and |dominates the floor of the |Aetherian Forest."],
			[FWL, 0, "Since the floor is dangerous, |the forest dwellers live in |the treetops instead,"],
            [FWL, 0, "and the Wall Runners built |the Rock Wall to contain him |from expanding the forest."],
            [TRI, 4, "Not even the Earth people |like him either? |That must suck."],
            [FWL, 2, "You saw it earlier, but |wherever Sylvanos walks, |grass grows beneath him."],
            [AZU, 1, "Huh..."],
            [FWL, 0, "When he's on that grass, he |can burrow underground to |ambush foes from below."],
			[FWL, 1, "He can also howl to make |the grass attack anyone |and anything above it."],
            [BOT, 0, "touch grassn't"],
			[TRI, 3, "You might need to fly for |this. Wanna borrow my wing |pack, Azu?"],
			[AZU, 6, "Nah.    |Thank you, though."],
            [CIN, 2, "Hmm... Maybe he'd calm down |if we threw him a treat! |Like... a bone-shaped log!"],
            [AZU, 3, "...I think he'd just lob |it back at us with |double the force."]
        ];
    break;
	
    case 14: // Elliana
        codec_dialogue = [
            [CIN, 3, "Is that a snake on a |mech?! That's wild!"],
            [AZU, 8, "(... I always wanted to |pilot a mech... |I'm kinda jealous.)"],
            [CIN, 1, "...You okay, Azu?"],
            [AZU, 4, "!!       |Of course I am. |...Anyway, who's that?"],
            [FWL, 0, "Elliana. She's a brilliant |engineer who dreamed of |flying with the Air Armada."],
			[FWL, 3, "She built that mech, the |YB-33, to fulfill her dream...        |and got rejected anyways."],
            [TRI, 2, "What?! That's ridiculous! |Her mech looks awesome!"],
			[FWL, 3, "It's saddening indeed. |As a fellow engineer, I only |have my utmost sympathies."],
			[FWL, 0, "And now she's out to prove |them wrong... with a whole |lot of explosives."],
            [CIN, 7, "This world is one screwed |up situation after the |other, isn't it?"],
            [AZU, 6, "...                   |May the snake |strike them down."],
            [TRI, 4, "Hard agree."],
			[FWL, 2, "But first, don't let her |strike YOU down, Azure."],
			[FWL, 0, "The YB-33 is loaded with a |wide array of weaponry, |like missiles and mines."],
			[FWL, 0, "Even the steam it lets out |can be used offensively."],
			[AZU, 3, "Fighting a heavy mech that |can bomb me down doesn't |seem very fair..."],
			[FWL, 0, "Luckily, Elliana herself has |to beware to not overuse |her artillery."],
			[FWL, 0, "She was too eager to |unleash it on the Armada, so |it has an overheating issue."],
			[AZU, 1, "What about it?"],
			[FWL, 0, "Elliana often has to blow |out steam to release the |heat from the mech."],
			[FWL, 1, "When it overheats, she |can't fly or use her ammo."],
            [TRI, 3, "Can't she blow out steam |to cool down when it's |all hot, though?"],
			[FWL, 4, "Ah, yeah, look out for that. |Her steam actually becomes |explosive in this state."],
			[AZU, 3, "I should just get my own |mech to even the scales..."],
            [BOT, 0, "snek"]
        ];
    break;
	
    case 15: // Shovel Knight
        codec_dialogue = [
            [AZU, 1, "He's here too..."],
            [BOT, 0, "the shovel |         |          is omnipresent"],
			[CIN, 3, "Shovel Knight does a lot of|things with that shovel, |huh?"],
			[CIN, 4, "Azu, scan it with your |Multi-Rod! I wanna see |a Shovel Mode!"],
            [AZU, 3, "First off, that'd be |stealing."],
            [AZU, 6, "Second, SK's shovel by itself |isn't doing much more than |what our Multi-Rods do."],
            [AZU, 2, "...Just take a look at all the |bajillion of other random |stuff he's pulling out."],
			[CIN, 7, "Fair..."],
			[CIN, 0, "Still, |there's one place |you can't find him in."],
            [TRI, 3, "...Where?"],
			[CIN, 2, "... |Our own game, of course!"],
            [AZU, 8, "...Can't be in something that |doesn't exist.                      |*sob*"],
            [FWL, 3, "We'll get there when |we get there, Azu."]
        ];
    break;

    case 16:
    case "1871989159": // Mollo + Workshollo
        codec_dialogue = [
            [AZU, 0, "Ah, this brings me back..."],
			[CIN, 1, "...? What's your history |with that guy, Azu?"],
            [AZU, 3, "Well...|None. Or at least none |on a personal level."],
            [AZU, 0, "It's just that me and|Mollo showed up around the|same time on the Workshop."],
            [AZU, 6, "We got into the same |tourneys... Even I started|using bombs for a while."],
			[TRI, 2, "Whoa, wait, you guys were |in tournaments together?!"],
			[AZU, 3, "Well, uh... yeah. |...Not like we're old friends |or anything though."],
			[CIN, 1, "Ooh... So it's like people who|study together for years,|but never talked once."],
            [BOT, 0, "you weren't in genesis 7|though"],
            [AZU, 4, "Shut up, BBot."],
			[FWL, 4, "...Uh. Do you... still |need any tips or anything?"],
			[AZU, 0, "Go ahead."],
			[FWL, 0, "Right. |Well, Mollo's got plenty of |different bombs."],
			[FWL, 0, "He's not immune to his own |explosions, though, so try |hitting them back at him."]
        ];
    break;

    case 17:
    case "2136440419": // Hodan + Workshodan
        codec_dialogue = [
            [BOT, 0, "the monkey"],
			[AZU, 1, "Why's there smoke coming |out of Hodan, anyway?"],
            [FWL, 2, "Oh, that isn't smoke. |That's steam. |Steam from his body sweat."],
            [CIN, 8, "Ew! So that's why he keeps |that towel around his |neck..."],
            [FWL, 1, "It's actually a bit more |impressive than it looks."],
            [FWL, 0, "He's an old sage who lives in |a hot springs resort, where |he practices 'Elementalism'."],
			[AZU, 1, "Elementalism?"],
			[FWL, 0, "It's when you're able to |harmonize all four Aether |elements and control them."],
			[TRI, 3, "Sounds OP."],
			[FWL, 1, "Not really. He mainly |just uses it to create |sweat spirits."],
			[CIN, 7, "Sweat... spirits?"],
			[FWL, 0, "Indeed. Hodan is attuned to |Water, and can combine it |with Fire to create sweat."],
			[TRI, 4, "I see. He can overheat |himself to vaporize |his sweat..."],
			[TRI, 0, "...And then he uses Air to |maintain the spirits!"],
			[FWL, 2, "Seems to be it. The spirits |can power-up his attacks |when he's next to them."],
			[FWL, 0, "He can also seemingly |combine Water with Earth |to control mud."],
			[CIN, 7, "..."],
			[AZU, 8, "......"],
            [FWL, 3, "His towel is a weapon too. |He can grab you with it, |and--"],
            [AZU, 7, "A-Actually! I don't want to |know anything else! I'll...       |just try to stay dry."],
            [CIN, 8, "Don't let his spirits |drag you to stinky hell!         |*shudder*"]
        ];
    break;

    case 18: 
    case "1913517643": // Pomme + Workshomme
        codec_dialogue = [
            [CIN, 7, "Azuuu...|Can I ask you something?"],
            [AZU, 3, "...What."],
            [CIN, 4, "........                 |We NEED to go to|a Pomme concert."],
            [AZU, 8, "That's not a question, Cinna."],
            [TRI, 2, "Ooh, count me in! I heard |she has a divine voice! |And she's so pretty!"],
			[CIN, 2, "You get it, Tripp! |Well, Azu?"],
			[FWL, 3, "Not so fast, you two. |Pomme's from the same |ruined future as Clairen."],
            [FWL, 0, "You'll likely be dealing with |a secret police force before |you step into a concert."],
            [CIN, 6, "Not a problem! |We can defend ourselves!"],
            [AZU, 3, "I am not fighting a|dystopian future's police|for that of all things."],
			[FWL, 0, "Pomme controls over sound |and can enhance her singing |voice as a result."],
            [FWL, 1, "She can sing to attack and |create a field of harmony |to augment her moves."],
            [BOT, 0, "why dose she floot"],
			[FWL, 3, "...Probably has to do with |her being attuned to the |Air element."],
			[FWL, 0, "She's a celebrity, so don't |be surprised if she sends |a bodyguard after you."],
            [AZU, 3, "So... this fight is |basically a concert anyway."],
            [CIN, 3, "Oh! True... Then, um, |good luck! |To both of you!"],
            [TRI, 4, "Just don't beat her |too much, okay, Azu?"],
            [AZU, 6, "No guarantees."]
        ];
    break;
	
	case 19: // Olympia
        codec_dialogue = [
			[CIN, 4, "Those crystals on her hands |are so shiny and pretty..."],
			[AZU, 1, "She looks ready to deck |anyone that looks at her |funny."],
			[FWL, 0, "That's Olympia. She's a |monk from the Crystal |Oasis, a mining settlement."],
			[FWL, 2, "When the Rock Wall was |built, some forest dwellers |were on its outer side."],
			[FWL, 3, "Inadvertently exiled, they |had to go live elsewhere. |Thus, the Oasis was born."],
			[CIN, 8, "They were locked out of |home?! That's screwed up!"],
			[AZU, 1, "A mining settlement... |That explains the |shiny gauntlets."],
			[FWL, 2, "Astute observation. In exile,|they developed the art |of gemstone manipulation."],
			[FWL, 0, "Olympia is no exception to |that, and she's already |pretty tough on her own."],
			[FWL, 1, "Beware of her crystal field. |She can break it to trap you |in crystals if you're inside."],
			[CIN, 1, "So she's kinda like... |A rough in the diamond."],
			[AZU, 3, "I think it's the other |way around, Cinna."],
			[CIN, 4, "Mm... whatever it is, |you probs shouldn't get |too close to her, Azu."],
			[AZU, 6, "...That's the plan."]
        ];
    break;
	
    case 20:
    case "1865940669": // Sandbert
        codec_dialogue = [
            [CIN, 1, "So... that's the famous |Sandbert? He looks so plain."],
            [AZU, 0, "Well... yeah. Though, without |him, a lot of Workshop |fighters wouldn't exist."],
            [BOT, 0, "correct. |he is the foundation of |workshop civilization"],
            [CIN, 3, "Oh! So he's like... |our Workshop grandpa?"],
            [AZU, 8, "...In an odd sort of way,      |yes."],
            [BOT, 0, "sandbert is filled with |sand. this allows him to |fight elemental fighters"],
            [CIN, 7, "...I don't get it."],
            [BOT, 0, "he knows your |darkest secret.       |but his lips are sealed."],
            [AZU, 3, "...Okay, now you're just |trying to make him sound |scary."],
            [BOT, 0, "you'll be scared when |you see his uspecial."]
        ];
    break;


    // The Super Blues
    case "2007375819": // BlueyBot
        codec_dialogue = [
			[AZU, 6, "Well, well.|Guess I'm up against |you now, BBot."],
			[CIN, 7, "Eh?! Did you guys|have a falling out?|I don't want you to fight..."],
			[BOT, 0, "no. this is merely an|exhibition match"],
			[AZU, 0, "Yeah, it's nothing serious.|Don't worry about it,|Cinna."],
			[CIN, 1, "Oh..."],
			[AZU, 2, "Anyways... I hope you got a|better plan than sending|your minions after me."],
			[BOT, 0, "why yes, I do in fact|have one"],
			[AZU, 1, "Oh?"],
			[MOZ, 0, "Hi, Papa Bot!|Hi, Cinna-pie and Zuzu!|Is a party going on?!"],
			[BOT, 3, "no"],
			[AZU, 4, "NO."],
			[CIN, 6, "Yes!"]
        ];
    break;

	case "2014106219": // Cinna
		codec_dialogue = [
			[CIN, 4, "Omigosh. We're gonna|fight each other, Azu?!"],
			[AZU, 6, "Seems like it.|           |Unless you don't want to."],
			[CIN, 7, "O-of course I don't... |I'd never--"],
			[CIN, 8, "WAIT. You scamp, you're|trying to make me forfeit|the match, aren't you?!"],
			[AZU, 9, "......."],																			// holding back laughter
			[CIN, 4, "Well, if we'll do this, don't |expect me to go easy just |'cause you're my big bro."],
			[AZU, 2, "Wouldn't dream of it. You do|have your own style with|the Multi-Rod, after all."],
			[AZU, 1, "...Still impressive that |Fowle managed to make an|exact copy of the original."],
			[TRI, 1, "That's my bro for you."],
			[CIN, 3, "Yeah... He's a real smart |guy, isn't he?"],
			[FWL, 3, "Oh, I wouldn't say I'm |THAT smart... |I'm just, uh, thorough."],
			[CIN, 2, "...But nevermind that, 'cause|you're about to find out|who's the cooler sibling."],			
			[AZU, 9, "...Pfft."],
			[CIN, 4, "I HEARD THAT."],
			[BOT, 2, "i too am in this|conversation"],
			[TRI, 0, "Yo, what'd I miss?"],
		];
	break;


	//My other WS characters
    case "3380391964":
	case "1932503649": // Troops (Legacy)
		codec_dialogue = [
			[TRO, 2, "Bluey?! |Oh wow, it really is you!"],
			[AZU, 6, "...Troops."],
			[CIN, 1, "'Bluey'? ...Waitwaitwait. |Why does a Koopa Troopa |know YOU, Azu?"],
			[TRO, 3, "(It's actually Koopa |PARAtroopa...)"],
			[AZU, 0, "Long story. |We've known each other |for a while."],
			[CIN, 4, "...Okay, now I need |that long story."],
			[BOT, 0, "i require| the lore"],
			[TRI, 2, "Hold EVERYTHING. |Who the HECK is this guy?!"],
			[TRI, 2, "Yellow backward cap, |wings... It's like I'm |looking at a weird mirror!"],
			[TRI, 5, "And you said his name is |Troops? Even the NAME is |weirdly similar!!"],
			[CIN, 1, "...Oh wow, you're right. |He's, like, a cute turtle |version of Tripp."],
			[FWL, 4, "...I can't even lie, |I am so confused."],
			[TRO, 2, "Huh? Who ARE all these |people? And why does that |guy kinda look like me?"],
			[AZU, 6, "My sister, friends, and |robot friend who happens |to like to look like me."],
			[AZU, 5, "But let's leave the intros |for later. Show me what |you've got, Troops."],
			[TRO, 4, "Ah... Right, right. |This is a fight after all. |Alright, here I come, Bluey!"],
			[TRI, 4, "...I still want an |explanation of some sort."],
		];
	break;
	
    case "2089998666": // Big Yoshi
        codec_dialogue = [
            [AZU, 0, "..."],
            [CIN, 0, "...|      |...He's... sitting there."],
            [AZU, 0, "...He indeed |is just sitting there."],
            [BOT, 0, "big yoshi"],
            [AZU, 0, "...Honestly..."],
            [AZU, 8, "...I don't even want |to fight him. He seems so |chill to be around."],
            [FWL, 4, "I wouldn't get too comfy. |He looks inoffensive, but he |can pull his weight around."],
            [FWL, 2, "He's a much fatter Yoshi |than typical, but his Flutter |Jump works all the same."],
            [AZU, 0, "Right..."],
            [FWL, 0, "Look out for when he chucks |eggs at you. He'll also throw |Yoshi Cookies, too."],
            [CIN, 4, "He throws cookies?! |What a waste! Why doesn't |he eat them instead?"],
            [FWL, 3, "Well, he CAN do that. And |you'll have to beware of |that too."],
            [FWL, 0, "When Big Yoshi eats cookies, |he'll gain a sugar rush that |makes him much faster."],
            [FWL, 0, "It'll also somehow make |him lighter, though, which |may work out for you."],
            [TRI, 3, "Eating cookies makes him |lighter? That sounds totally |backwards."],
            [FWL, 3, "The world of Mario is a |strange one. Don't you |worry about it."],
            [AZU, 6, "...Okay, I'll just ensure |he enters a diet, then."],
        ];
    break;

    case "2669553388":
    case "2160644191": // Old Man
        codec_dialogue = [
            [AZU, 0, "What a tiny old man.|What's he doing here?"],
            [CIN, 1, "Maybe he needs help|crossing the street..."],
            [AZU, 1, "What street?|We're in an elevated arena."],
            [CIN, 1, "Hmm..."],
            [CIN, 5, "Then maybe he's just|grumpy and hasn't had his|morning coffee."],
	        [AZU, 3, "I think there's better |places to look for coffee |than a battle arena..."],
			[BOT, 3, "you darn kids |get off my property"]
        ];
    break;

    case "2310580951": // 64 Mario
        codec_dialogue = [
            [AZU, 1, "Huh. |That's Mario, isn't it? |He looks kinda off."],
            [CIN, 1, "Yeah, he looks all... blocky."],
			[TRI, 3, "And his eyes and mustache |look like stickers."],
            [BOT, 0, "that is indeed a mario. |specifically of the |sixty-four kind"],
            [AZU, 0, "The sixty-four kind?"],
            [BOT, 0, "the nintendo"],
            [CIN, 0, "So he's not the actual |Mario?"],
            [FWL, 0, "Well, he is. Specifically, he is |Mario from Super Mario 64. |You know, the 1996 game."],
            [FWL, 2, "He has all of his tricks from |that game, like the Dive, |Long Jump, Triple Jump..."],
			[FWL, 0, "He'll also use the Wing Cap |to glide, or the Metal Cap |to tank through hits."],
			[TRI, 2, "Whoa, sounds like he's |gonna be able to zip |all over the place then."],
			[TRO, 2, "I'm so glad I'm not |in Bowser's army..."],
			[TRI, 3, "Uh, who are you again?"],
            [AZU, 3, "...I still don't get the |sixty-four part."],
            [BOT, 0, "the nintendo"]
        ];
    break;
	

    case "2489599400": // Tape
        codec_dialogue = [
            [CIN, 0, "So uh... Let me get|this straight."],
            [CIN, 1, "Is that--"],
            [AZU, 6, "Yes, Cinna,      |that is a giant roll of|tape."],
            [CIN, 7, "...Why do you say that like|it's a normal thing to see?"],
            [AZU, 3, "Well, it's not the only|sentient everyday object|we've run into around here."],
			[FWL, 3, "That is no regular sentient |tape either. ...Not that |there's a standard for that."],
			[FWL, 1, "That tape was a foe of |Mario's."],
            [CIN, 4, "Mario??? As in THE Mario?!"],
			[FWL, 0, "It was originally a |regular stationery, owned |by an origami craftsman."],
            [AZU, 6, "Why was an office supply |beefing with Mario, though?"],
			[FWL, 0, "The craftsman was a Toad |who also folded the |Origami King, Olly."],
			[FWL, 4, "Olly revolted against his |creator, ran away and took |his origami-making supplies."],
			[FWL, 0, "These supplies were brought |to life as Olly's henchmen,       |the Legion of Stationery."],
			[FWL, 2, "The roll of tape you're |seeing is part of that |Legion."],
			[AZU, 8, "...Do you have any idea |how freaking strange all of |this sounds?"],
			[FWL, 4, "Yeah, yeah, I know...     |But nevermind that."],
			[FWL, 0, "Tape swaps its moves |depending on whether it's |on its dispenser or not."],
			[FWL, 0, "It's stronger and heavier |on it, but faster and |lighter out of it."],
            [AZU, 3, "Okay. The roll of tape|can change stances.           |Sure."],
			[TRI, 0, "It's one stylish tape. You |seen its pompadour when |it's out of the dispenser?"],
			[BOT, 0, "it's a gangster"],
            [AZU, 8, "...Of course the roll |of tape is a gangster. |Of course."]
        ];
    break;


    case "2799785099": // Sir Kibble
        codec_dialogue = [
            [CIN, 1, "What's inside that armor...?"],
            [AZU, 0, "Pretty sure there isn't|anything in it."],
			[FWL, 1, "That's Sir Kibble. A |denizen of Dream Land, |Kirby's homeland."],
			[FWL, 2, "He wields sharp boomerang |blades, which can hit you |on the way back."],
            [AZU, 1, "That's his deal? |Boomerangs?"],
			[FWL, 0, "He's pretty skilled with |them. He also uses them |in melee combat."],
			[FWL, 0, "His Final Cutter is a stylish |move, at least when you're |not on the receiving end."],
			[BOT, 0, "holy moly it's sir kibble"],
            [CIN, 1, "Uh... yes?"],
			[BOT, 1, "SIR KIBBLE THE GOAT |YEEEEAAHHHH #SirKibble|#TheChamp #GOAT #Based|#Peak #Kino"],
			[AZU, 0, "What."],
            [FWL, 4, "I didn't know BBot was|such a big fan of this|guy."],
			[BOT, 4, ".......       |.......          |......."],
			[BOT, 2, "uh            |           what"],
			[TRI, 4, "Um, I think I got |him back to normal |now."],
			[FWL, 3, "...Thank you."],
			[BOT, 0, "i was over taken by |       sb"],
            [AZU, 8, "...That was weird."]
        ];
    break;

    case "3123375474": // Miles Edgeworth
        codec_dialogue = [
            [AZU, 0, "Is that guy wearing a|cravat? That's so 17th|century."],
            [CIN, 4, "It looks good on him.|Maybe it'd look better on|you than the scarf, Azu!"],
            [AZU, 3, "Will you stop making |fun of my scarf?"],
            [CIN, 5, "Kidding~"],
			[FWL, 4, "This is a weird one. |You're facing off against |Miles Edgeworth."],
            [AZU, 1, "What's weird about it?"],
			[FWL, 3, "Well, he's not exactly known |to be a fighter. Not in the |traditional sense, anyway."],
			[FWL, 0, "His real battles are in the |court of law. He's a |quite famous prosecutor."],
			[CIN, 1, "He's kind of |handsome."],
			[FWL, 0, "He used to be... infamous, |but thanks to a friend, he's |better about it nowadays."],
            [AZU, 0, "So, what's Mr. Fancy Suit |gonna do in a fight?"],
			[FWL, 0, "In this world, he's able to |physically manifest his logic |as traps he can place."],
			[TRI, 3, "So that's what those weird |flying cards are..."],
			[FWL, 1, "He can then 'connect the |dots' and detonate |them with an 'Eureka!'"],
			[FWL, 2, "If you're hit by that, |he can then blow you |away with an 'Objection!'"],
			[TRI, 4, "...This is making my |head hurt."],
            [AZU, 6, "He is literally wielding logic |and deductive reasoning.|It's weird, but kinda cool."],
            [CIN, 2, "You think he'd help if we |got in trouble with |the law?"],
            [AZU, 0, "Uh.           |No, he's not that|kind of lawyer, Cinna."],
            [CIN, 7, "Phooey..."],
			[BOT, 2, "you are not a clown. |you are the entire circus"],
        ];
    break;

    case "3380395299": // Ms. Game & Watch
        codec_dialogue = [
			[CIN, 1, "Whoa, that lady is paper |thin! She's like one of those |paper cutout figures!"],
			[AZU, 0, "She looks like she stepped |right out of a calculator |screen."],
			[BOT, 0, "error: missing z-axis. |cannot calculate depth"],
			[FWL, 1, "She's from the same |place as Mr. Game & Watch."],
			[FWL, 2, "More specifically, she's |the lady in the gas station |in 'Oil Panic'."],
			[TRI, 1, "Oh, let's call her |Ms. Game & Watch!"],
			[CIN, 0, "Shouldn't it be Mrs.?"],
			[TRI, 4, "I dunno if she's married."],
			[CIN, 1, "Oh... Fair."],
			[TRI, 0, "She's got a lot of tools. |Look, she has a |hammer like you guys!"],
			[AZU, 1, "And a hockey stick. And |a giant crab. ...Where is she |keeping all that?"],
			[CIN, 1, "Maybe she has her own |Multi-Rod?"],
			[AZU, 3, "...Definitely not."],
			[FWL, 3, "She seems to have a couple |of the same tools as Mr., |but they may be different."],
			[FWL, 3, "Her version of 'Judge' |has to be timed instead of |getting a random number."],
			[FWL, 2, "She's also flat like him, |which probably means she's |just as easy to blow away."],
			[CIN, 0, "But hey, if she's so flat,|then how can we see her |from the front?"],
			[AZU, 7, "I don't think we're |ready for the answer|to that..."]
        ];
    break;
	

	case "2193855004": // EXW1 Bluey (old azure build)
			codec_dialogue = [
				[AZU, 7, "Holy crap, I looked ROUGH|back then."],
				[CIN, 0, "Whoa. Pretty sure that was|from when I still wore|a purple shirt."],
				[BOT, 2, "and when we were just|taunt cameos"],
				[AZU, 1, "...Y'know, I had completely|forgotten I used a|Suitcase Mode back then."],
				[CIN, 3, "Don't forget the Dumbbell |Mode! And the weird spiky |balls. Or Hand Mode--"],
				[CIN, 7, "Oh, wait, we still|use that one."],
				[AZU, 6, "...That's the beauty of the|Multi-Rod."],
				[TRI, 3, "Y'guys think the Multi-Rod's|creator has any idea of|what it's been used for?"],
				[CIN, 0, "Um... |If they do,"],
				[CIN, 7, "I hope they don't ask if|it's been used with a|Plunger Mode."],
				[AZU, 8, "Uh, yeah."],
				[FWL, 4, "Whoa, whoa, whoa. |Azu. Cin. Guys. Please don't |tell me you've..."],
				[CIN, 8, "W-wait, no! |Y-you got it all wrong!!! |Azu, help me here!!!"],
				[AZU, 7, "...!!! |(Dangit, he was |LISTENING?!)"]
			];
    break;
		

	//WS characters I contributed to but don't consider "mine"
	case "2839808881": // Kirby (Dream Collection)
			codec_dialogue = [
				[CIN, 3, "Omigosh!! Kirby!! |The actual Kirby! |He's so round and cute!"],
				[AZU, 1, "Whoa. The hero of |Dream Land himself? |Here?"],
				[BOT, 0, "scanning... |kirby confirmed. |threat level: infinite"],
				[AZU, 2, "You gotta respect him, |though. His Copy Abilities |are pretty impressive."],
				[AZU, 5, "They're kinda like our |Multi-Rod Modes, except he |does it all naturally."],
				[CIN, 1, "Wait. Doesn't he get |those powers by|eating people?"],
				[AZU, 0, "Yeah. Like how we scan |stuff to add them to our |Multi-Rod."],
				[TRI, 2, "So if he ate me, would he |copy my flow? Maybe |get my cap?"],
				[FWL, 3, "I'd prefer if we didn't |test that."],
				[CIN, 4, "Woah... We're like, Kirbies... |but human and boring|and uncute."],
				[TRI, 3, "Or the Multi-Rod is a Kirby."],
				[AZU, 1, "........"],
				[AZU, 4, "(That's genius. |Why didn't I think of that?)"],
			];
    break;
	
	case "3139883935": // Mrs. Sandbert
        codec_dialogue = [
				[CIN, 1, "Is that... |Sandbert's wife?"],
				[AZU, 1, "I think so. Same, uh, |rectangular build."],
				[CIN, 3, "She has a little ribbon |and lipstick, though."],
				[BOT, 0, "ms. sandbert |real name: sandbetty"],
				[CIN, 1, "Would that make her... |the matriarch of Workshop?"],
				[AZU, 3, "I don't think so. She was |likely made from her husband|like the rest of us."],
				[CIN, 1, "Hmm. |So what's her deal? |Can she fight?"],
				[BOT, 0, "she eats cobblestone"],
				[AZU, 3, "What."],
				[BOT, 0, "she acquired mythical |artifacts while sandbert |fought for his life"],
				[BOT, 2, "they gave her|extreme power. |unspecified type"],
				[AZU, 3, "...Consider my pants brown |for this information."],
				[BOT, 0, "she also knows various |things of interest"],
				[CIN, 4, "Like what?"],
				[BOT, 0, "your ip address."],
				[AZU, 0, "........."],
				[CIN, 0, "........."],
				[BOT, 3, "jokes on her though. |i have hers too          |it's 3139883935"],
				[AZU, 8, "Is doxing even a thing |for Workshop fighters...?"],
        ];
    break;	

	case "3513247320": // Mega Man (Spamite)
        codec_dialogue = [
				[AZU, 1, "I never thought I'd|run into Mega Man|ever in my life..."],
				[CIN, 3, "He's a guy all in blue |who shoots stuff...   |Just like you, Azu!"],
				[BOT, 0, "correction. |he is a super fighting |robot."],
				[CIN, 2, "Oh! So he's a blue robot|who shoots stuff!|Just like YOU, BBot."],
				[AZU, 6, "When you put |it like that..."],
				[TRI, 3, "He copies the powers of the |robots he beats... like how |the Multi-Rod scans things."],
				[FWL, 3, "He's certainly more |versatile than the Rod, |though, so there's that."],
				[BOT, 0, "scanning for plagiarism... |he has a buster. |i have hand repulsors."],
				[BOT, 3, "he stole my entire flow."],
				[FWL, 3, "BBot... He's been around |since the 80s. You were |built only a few years ago."],
				[BOT, 3, "i am initiating a |copyright lawsuit."],
				[CIN, 4, "You can't sue Mega Man!"],
				[BOT, 3, "watch me."],
				[AZU, 8, "(We can kiss that future |game goodbye if he actually |pulls that stunt...)"],
        ];
    break;
	
    // GENERIC FALLBACK
    default:
        codec_dialogue = [
            [CIN, 4, "Woah, who's that?"],
			[FWL, 3, "I've got no info on this. |I gotta research more..."],
            [BOT, 0, "it is none other than |" + get_char_info(codec_target.player, INFO_STR_NAME)],	
            [AZU, 3, "You say that like we're |supposed to know who |that is..."],
            [BOT, 0, "i also have their IP address           |it's " + string(codec_target.url)],
            [TRI, 3, "I dunno how useful|that info is, BBot..."],
            [BOT, 2, "whatever.|just read the |steam workshop page bro"],
            [AZU, 6, "Whoever it is,  |I don't really care."],
            [AZU, 2, "I mean...    |I gotta fight 'em all |the same, anyway."],
            [CIN, 6, "Yeah!  |Go get 'em, Azu!"],
        ];
    break;
}

codec_max_pages = array_length(codec_dialogue);