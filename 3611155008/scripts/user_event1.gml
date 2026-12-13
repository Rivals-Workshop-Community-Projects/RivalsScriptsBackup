switch special_url{
	case CH_ZETTERBURN: //CH_ZETTERBURN
	codec_play = [
		msg("yi", 0, 50, "It seems I'm fighting Zetterburn."),
		msg("ruyi", 0, 10, "Correct, my lord Yi. He's the heir to the throne of the Fire Capital."),
		msg("kuafu", 0, 22, "Oh, he's royalty?"),
		msg("kuafu", 1, 72, "...Not what I expected. Is wearing loincloth considered formal attire in the Fire Capital?"),
		msg("kuafu", 3, 9, "More importantly, why is he on fire? Shouldn't that hurt him?"),
		msg("ruyi", 0, 3, "According to information, people from the Fire Capital are born with fire element coursing through their bodies."),
		msg("ruyi", 0, 1, "As a result, they can control their flames freely without harming themselves."),
		msg("ruyi", 0, 0, "This trait has earned them a reputation as formidable warriors."),
		msg("ruyi", 0, 12, "That said, while Zetterburn's flames make him a dangerous opponent, his recovery is a significant weakness."),
		msg("ruyi", 0, 33, "Remain vigilant and use that to your advantage when the opportunity arises, my lord."),
		msg("kuafu", 6, 53, "Try not to get burnt to a crisp, bro!"),
		msg("yi", 0, 4, "Good observation. I was just about to consider doing that."),
		msg("kuafu", 4, 53, "I can't tell if you're being sarcastic or not..."),
		msg("yi", 0, 51, "I'll let you decide on that."),
	];
	break;
	case CH_ORCANE: //CH_ORCANE
	codec_play = [
		msg("kuafu", 1, 66, "What is that thing? It reminds me of those visual projections inside the bowls of the Shanhai 9000."),
		msg("ruyi", 0, 9, "The creature is named Orcane."),
		msg("ruyi", 0, 35, "My analysis confirms that his body is 100% water, and has the ability to liquefy his entire form at will"),
		msg("yi", 0, 62, "An aquatic creature that can turn into water? Fascinating..."),
		msg("ruyi", 0, 28, "Do not be deceived by his appearance, my lord. Orcane is cunning in battle."),
		msg("ruyi", 0, 38, "He can generate puddles and teleport between them instantaneously.He uses this ability for thievery and infiltration."),
		msg("ruyi", 0, 0, "Yet despite his questionable methods, he never hesitates to defend Merchant Port whenever it is in danger."),
		msg("shuanshuan", 1, 104, "Wow! He's like a folklore Hero!"),
		msg("shuanshuan", 1, 126, "Hey, Yi, could you bring him back? I could use some of his tricks as an inspiration for my story I'm writting."),
		msg("kuafu", 5, 1, "Absolutely not! I won't have it set foot in the Four Seasons Pavilion!"),
		msg("kuafu", 4, 7, "What if it breaks something? Steal something? Floods the entire place? Or worse, carrying diseases!"),
		msg("kuafu", 5, 76, "I'm fine with whatever stuff Yi finds for you. But this is where I draw the line!"),
		msg("shuanshuan", 2, 27, "But Orcane helped protect Merchant Port, didn't he? So he can't be all bad."),
		msg("kuafu", 4, 98, "Ugh! You're impossible to reason with, Apeman! Bro, back me up here!"),
		msg("yi", 0, 4, "Kuafu does have a point. Orcane's behaviour is rather... questionable."),
		msg("yi", 0, 60, "That said, I am fascinated by his ability to liquefy his own body."),
		msg("yi", 0, 61, "I would like to bring him back for further research after this fight."),
		msg("kuafu", 4, 117, "YI!")
	];
	break;
	case CH_WRASTOR: //CH_WRASTOR
	codec_play = [
		msg("yi", 0, 38, "I don't know why, but this guy already irritates me..."),
		msg("ruyi", 0, 0, "That's Wrastor, ace of the military group known as the Air Armada."),
		msg("ruyi", 0, 36, "According to records, he was a gifted student at his academy."),
		msg("ruyi", 0, 9, "After joining the Air Armada, he became infamously known for his ferocity, unpredictability, and arrogance."),
		msg("yi", 0, 34, "He certainly reminds me of Goumang in ways... ugh...."),
		msg("kuafu", 3, 25, "He's fast, sure. But he looks light enough that you could flick him into orbit."),
		msg("ruyi", 0, 10, "Your observation is astute, Lord Kaufu. His lightweight makes him mobile, but also vulnerable."),
		msg("ruyi", 0, 24, "Lord Yi, use that to your advantage to send Wrastor flying."),
	];
	break;
	case CH_KRAGG: //CH_KRAGG
	codec_play = [
		msg("shuanshuan", 3, 14, "Whoa! That guy looks huge!"),
		msg("kuafu", 3, 26,"No kidding. He certainly looks well-built. Oh, how envious I am!"),
		msg("ruyi", 0, 0, "That's Kragg, defender of the Aetherian Forest and one of the Wall Runners who build and patrol the Rock Wall."),
		msg("yi", 0, 60, '"Wall Runner?"'),
		msg("yi", 0, 50, `Judging by his build, I'd say "Wall Jogger" would be a more accurate title for him.`),
		msg("ruyi", 0, 10, "Despite their appearance, Kragg's people can curl into a ball and traverse terrain at remarkable speeds."),
		msg("kuafu", 0, 68, "I've been wondering... why did they build that wall around a forest in the first place?"),
		msg("ruyi", 0, 36, "The reason for that is to contain the forest."),
		msg("kuafu", 1, 21, "Contain the forest?"),
		msg("ruyi", 0, 10, "The heart of the Aetherian Forest was plunged into a perpetual rage. Since then, the forest continued to expand without end."),
		msg("ruyi", 0, 2, "The Wall Runner built the Rock Wall to keep it from spreading."),
		msg("ruyi", 0, 38, "If the wall were to collapse, the forest would engulf all of Aether, and possibly the entire planet."),
		msg("kuafu", 3, 116, "The forest itself is contagious?! How horrifying!"),
		msg("ruyi", 0, 35, "It is the Wall Runners' duty to ensure The Rock Wall does not fall. A heavy responsibility they all carry on their shoulders."),
		msg("yi", 0, 63, "I see...then Kragg has my respect."),
		msg("ruyi", 0, 13, "As for Kragg, he can manipulate the earth around him, creating earth pillars and constructs for combat."),
		msg("ruyi", 0, 35, "However, those pillars are also his weakness. Destroying the pillar he's standing on will leave him helpless."),
		msg("ruyi", 0, 29, "Lord Yi, use your Azure Bow to destroy the pillar whenever the opportunity strikes.")
	];
	break;
	case CH_FORSBURN: //CH_FORSBURN
	codec_play = [
		msg("yi", 0, 40, "Judging by the way that man is watching me, I'd assume he's an assassin sent to take my head."),
		msg("ruyi", 0, 37, "Worry not, my lord."),
		msg("ruyi", 0, 0, "That's Forsburn, the elder brother of Zetterburn."),
		msg("ruyi", 0, 5, " And from what I can gather, he appears more interested in judging your character than taking your life."),
		msg("kuafu", 1, 71, "Wait? He's Zetterburn's brother?"),
		msg("kuafu", 1, 25, "I don't see the resemblance at all. Maybe he's from the other side of the family?"),
		msg("ruyi", 0, 9, "Forsburn was once his father's diplomatic aide in the Fire Capital."),
		msg("ruyi", 0, 11, "Upon uncovering corruption within the capital, he sought to inform his father."),
		msg("ruyi", 0, 2, "Before he could do so, his father was murdered, and Forsburn was framed for the crime."),
		msg("ruyi", 0, 10, "Forced to flee, he found refuge among the Smoke Clan, who taught him to wield smoke in pursuit of justice."),
		msg("ruyi", 0, 1, "His mastery of smoke allows him to conceal himself and create clones to deceive his opponents."),
		msg("kuafu", 3, 42, "With skills like that, he'd fit in the Divine Dragon Division."),
		msg("shuanshuan", 3, 14, "Wait! What about Zetterburn? Did he ever find out?"),
		msg("ruyi", 0, 9, "Zetterburn was tricked into believing his brother was responsible and viewed him a traitor."),
		msg("ruyi", 0, 12, "However, the truth behind their father's death came to light, and they later reconciled."),
		msg("shuanshuan", 1, 64, "Yay! I'm glad they made up after a misunderstanding."),
		msg("ruyi", 0, 8, "Unfortunately, both are branded as traitors by the perpetrator responsible for their father's death, who now rules the Fire Capital."),
		msg("yi", 0, 45, "Accused of treachery and exploited for another's ambitions..."),
		msg("yi", 0, 28, "..."),
		msg("yi", 0, 2, "Whether Forsburn deems me trustworthy or not, I hope he finds the same justice that I seek...")
	];
	break;
	case CH_MAYPUL: //CH_MAYPUL
	codec_play = [
		msg("ruyi", 0, 0, "Lord Yi, it appears you're fighting Maypul."),
		msg("yi", 0, 10, "Anything I should know about her?"),
		msg("ruyi", 0, 9, "According to the information I gathered, she is the self appointed guardian of the Aetherian Forest, charged with watching over it."),
		msg("ruyi", 0, 10, "Her people are tree dwellers who live high in the canopy, as the forest floor is extremely dangerous to inhabit."),
		msg("ruyi", 0, 2, "She fights alongside her carnivorous plant companion, Lily, to keep threats out of the forest."),
		msg("kuafu", 6, 51, "I can certainly picture you as a tree dweller, bro. Espically With all the swinging and wall running you do."),
		msg("yi", 0, 39, "What do you take me for? One of Kunlun's wildlife?"),
		msg("ruyi", 0, 8, "As I was saying..."),
		msg("ruyi", 0, 12, "While not patrolling, she spends most of her time back home with her grandmother and her sibling, Mayreed."),
		msg("shuanshuan", 1, 104, "Oh, Maypul has a sibling? Maybe we could be friends perhaps?"),
		msg("yi", 0, 46, " That depends on how this fight goes... But I wouldn't get your hopes up."),
		msg("shuanshuan", 0, 91, "It's alright! Making friends isn't so hard. Maybe I can cook something or make a gift for them."),
		msg("yi", 0, 1, "Knowing you, Shuanshuan, you certainly have a knack for making friends easily. I'll let her know after this battle."),
		msg("kuafu", 6, 51, "If only someone had that kind of charm. Might've saved a few moments back in Penglai..."),
		msg("yi", 0, 12, "I have no idea what you're talking about..."),
		msg("kuafu", 6, 33, `Oh, I think I know, Mr. "Reading Behind Books All Day".`),
		msg("yi", 0, 40, "Kuafu, shut it."),
	];
	break;
	case CH_ABSA: //CH_ABSA
	codec_play = [
		msg("yi", 0, 36, "I can feel static coursing through my fur. Where is it coming from?"),
		msg("ruyi", 0, 0, "That would be from your opponent, Absa, an engineer and martialist of the Air Alliance."),
		msg("ruyi", 0, 9, "From the reports I gather, She specialises in the study of atmospheric phenomena."),
		msg("ruyi", 0, 1, "Through years of dedication, she mastered the ability to wield lightning itself."),
		msg("ruyi", 0, 5, "In fact, she generated a permanent storm at the foot of Tempest Peak to conceal it from outsiders."),
		msg("yi", 0, 0, " That is certainly an impressive feat."),
		msg("ruyi", 0, 28, "Indeed. As you can see, she creates storm clouds and places them across the battlefield."),
		msg("ruyi", 0, 28, "She can detonate them remotely or channel lightning through them to strike distant targets."),
		msg("shuanshuan", 1, 14, "Those clouds look pretty comfortable. I bet they're as soft as pillows!"),
		msg("kuafu", 0, 68, " I was thinking the same thing! Imagine replacing my hovering chair with one of those clouds."),
		msg("yi", 0, 51, "Kuafu, I feel the moment you sit on one of those, your journey will not be to the heavens but to the underworld."),
		msg("kuafu", 5, 3, "You're exaggerating! I'm sure her clouds could carry me and take me on a journey afar!"),
		msg("shuanshuan", 3, 61, "Maybe all the way to the westside, perhaps?"),
		msg("yi", 0, 44, "I very much doubt that..."),
	];
	break;
	case CH_ETALUS: //CH_ETALUS
	codec_play = [
		msg("yi", 0, 51, "I can feel the temperature here dropping rapidly... This isn't natural."),
		msg("ruyi", 0, 10, "The cause of that is due to your opponent, Etalus, a legendary warrior of the Ice Barrens."),
		msg("ruyi", 0, 13, "He can manipulate ice at will. By absorbing the ice beneath him into his armour, he can increase his durability. However, his large size makes him an easy target."),
		msg("yi", 0, 38, "I see... Then I should-"),
		msg("yi", 0, 53, "-Cough-"),
		msg("shuanshuan", 3, 126, "Yi? Are you alright? You don't look so good..."),
		msg("yi", 0, 28, "Don't worry. I'm fine... "),
		msg("yi", 0,  54, "-Cough-"),
		msg("kuafu", 2, 121, "Oh no, don't tell me...Has the Tianhuo virus arrived to claim you? Say it ain't so!"),
		msg("ruyi", 0, 29, "There is no need to panic. Lord Yi is simply suffering from a common cold due to the low temperatures in the area caused by Etalus."),
		msg("yi", 0,  5, "Achoo!"),
		msg("kuafu", 6, 49, "Oh! that's a relief..."),
		msg("shuanshuan", 0, 115, "In that case, I'll make something warm when you get back!"),
		msg("yi", 0, 1, "It was just a regular sneeze, Shuanshuan. I'll be fine."),
		msg("shuanshuan", 2, 96, "Nu uh! That's exactly what someone with a cold would say. Im not falling for that!"),
		msg("yi", 0, 38, "I do not have a-"),
		msg("yi", 0,  6, "Achoo!"),
		msg("shuanshuan", 0, 29, "See? You can't trick me! Besides, you might like this one."),
		msg("shuanshuan", 1, 26, "On my travels with Ah-Nong, locals taught me a recipe called hot cocoa. It's made with warm milk and a sweet called chocolate."),
		msg("yi", 0, 62, "That does sound appetising... Very well, I'll take that offer."),
		msg("kuafu", 3, 42, "Warm milk, you say? Now I've gotta try this!"),
		msg("shuanshuan", 1, 61, "In that case, I'll make enough for everyone when Yi Gets Back!"),
	];
	break;
	case CH_ORI: //CH_ORI
	codec_play = [
		msg("yi", 0, 15, "What is that creature? I've never seen a living being radiate such intense light."),
		msg("shuanshuan", 3, 6, "Wow! they're brighter than lanterns!"),
		msg("ruyi", 0, 35, "That's Ori, a guardian spirit from the Forest of Nibel. Accompanied by their companion, Sein, a fragment of the Spirit Tree's light."),
		msg("shuanshuan", 3, 103, "Spirits?! You mean like in those stories you told me to help me fall asleep?"),
		msg("yi", 0, 14, "Don't be ridiculous. They're both likely two separate species that naturally produce strong bioluminescence."),
		msg("yi", 0, 60, "Though, I can't shake the feeling of nostalgia when I think about it..."),
		msg("ruyi", 0, 9, "Both Ori and Sein are byproducts of the Spirit Tree's light, you could readily refer to both as the Heart of the Forest."),
		msg("yi", 0, 63, "..."),
		msg("ruyi", 0, 6, "My Lord? You appear to be creating a needless hypothesis in your head. Is something the matter?"),
		msg("yi", 0, 19, "No, Abacus. I was just thinking, the air around these two feels almost warmly nostalgic."),
		msg("kuafu", 4, 61, "In what way?!"),
		msg("yi", 0, 18, "It isn't quite the same, but it reminds me of whenever I tap into a Root Node. Could this Spirit Tree have some sort of connection to Fusang?"),
		msg("shuanshuan", 1, 24, "Maybe you could ask them about it after!"),
		msg("kuafu", 1, 66, "Aren't they from an entirely different point of origin to even the lands of Aether? If Fusang doesn't exist here, why would it exist there?"),
		msg("ruyi", 0, 0, "Lord Kuafu appears to be mostly correct in the assumption."),
		msg("ruyi", 0, 2, "However, that does not make it definite. Gathering more information would assist in understanding your adversary much better."),
		msg("yi", 0, 3, "...Alright. Examine Ori and Sein closely in the upcoming match. Gather as much data as possible.")
	];
	break;
	case CH_RANNO: //CH_RANNO
	codec_play = [
		msg("yi", 0, 60, "The way that monk manipulates his poison around... It's remarkably similar to qi."),
		msg("ruyi", 0, 0, "That's Ranno. From what I can gather, he's a master of martial arts, but he rarely shows his skills."),
		msg("ruyi", 0, 12, "How fortunate for you to witness his true skill firsthand, my Lord. You may learn something from this encounter."),
		msg("yi", 0, 0, "The Limitless Realm taught me many things. Perhaps this battle has something to teach me as well."),
		msg("kuafu", 6, 45, "Yeah, and who knows? Maybe you'll learn poison immunity, just like that other strange Apeman."),
		msg("kuafu", 6, 40, "Then the two of you can figure out which plants in Aether are actually edible."),
		msg("yi", 0, 39, "I'm a scientist, not a food taster...If you're that picky, you can always ask Shuanshuan."),
		msg("kuafu", 4, 38, "I mean, he did go out to get rations...But what if they're poisonous? That's what troubles me!"),
		msg("shuanshuan", 1, 6, "Hey, we're back! We've gathered plenty for tonight's dinner!"),
		msg("kuafu", 1, 69, "And how do you know they're not poison?"),
		msg("shuanshuan", 0, 62, "Ah-Nong came with me. He tastes everything first to make sure they're not poisonous."),
		msg("kuafu", 0, 72, "Huh, you know what? That Apeman is pretty reliable after all..."),
		msg("ruyi", 0, 37, "Returning to the battle at hand, my Lord, be mindful of Ranno's poison. Prolonged exposure will steadily increase the damage you receive."),
		msg("ruyi", 0, 13, "And under no circumstances should you allow his tongue to strike you."),
		msg("yi", 0, 39, "His...tounge?"),
		msg("ruyi", 0, 33, "Correct, My Lord. Should it strike you, Ranno will pull you in, swallow you whole, and imprison you within a poisonous bubble, leaving you vulnerable."),
		msg("kuafu", 4, 34, "Ew! I think I've just lost my appetite tonight..."),
	];
	break;
	case CH_CLAIREN: //CH_CLAIREN
	codec_play = [
		msg("yi", 0, 62, "This woman's gear look similar to the Dusk Guardians... Is she a Solarian?"),
		msg("ruyi", 0, 0, "No, my lord. That's Clairen. She originates from the future of this world."),
		msg("yi", 0, 12, "The future...? Is that even possible?"),
		msg("ruyi", 0, 35, "From the records I have gathered, she hails from a dark era ruled by the Eternal Emperor,Loxodont."),
		msg("ruyi", 0, 9, "Clairen climbed her way through the ranks to get close to Loxodont and earn a chance to kill him. However, her attempt failed.."),
		msg("ruyi", 0, 1, "After her failed attempt, she escaped using a time-travel device and journeyed to this era to strike Loxodont at his weakest."),
		msg("yi", 0, 14, "A device that can cross time... I never imagined such technology could exist, especially in this world's future."),
		msg("kuafu", 3, 6, "If we had that kind of tech, we could fix our history, and undo the Tianhuo!"),
		msg("kuafu", 3, 41, "Abacus, can you pinpoint the location of-"),
		msg("yi", 0, 33, "Forget it, we should leave it be, Kuafu."),
		msg("kuafu", 1, 23, "Huh? Why? Don't you want to change things?"),
		msg("yi", 0, 49, "Even if I wanted to, the concept of time travel sounds risky. I'm not willing to take that chance."),
		msg("ruyi", 0, 37, "Lord Yi is correct. Any interference can cause catastrophic ripple effects."),
		msg("ruyi", 0, 38, "Even a minor change can erase anyone from existence if not careful."),
		msg("kuafu", 4, 28, "Erased from existence?! I didn't think the consequences were THAT extreme!"),
		msg("kuafu", 2, 32, "...Perhaps It's best to let it go."),
		msg("yi", 0, 41, "Good...Abacus, analysis?"),
		msg("ruyi", 0, 13, "The tip of Clairen's plasma blade is extremely lethal, so exercise caution."),
		msg("ruyi", 0, 42, "Furthermore, she can generate a plasma field that disrupts projectiles, rendering your Mystic Nymph ineffective."),
		msg("ruyi", 0, 39, "My proposal: When she performs Plasma Echo, evade, then counter immediately, my Lord."),
	];
	break;
	case CH_SYLVANOS: //CH_SYLVANOS
	codec_play = [
		msg("yi", 0, 27, "This beast looks relentless..."),
		msg("ruyi", 0, 13, "Exercise extreme caution, my Lord. Your opponent is none other than Sylvanos, deity of the Aetherian Forest."),
		msg("kuafu", 3, 6, "The god of the forest himself?!"),
		msg("ruyi", 0, 0, "Indeed. According to historical records, a war once ravaged the Aetherian Forest, and its trees were harvested for profit long ago."),
		msg("ruyi", 0, 2, "These events awakened Sylvanos, who worked tirelessly to regenerate the forest."),
		msg("ruyi", 0, 8, "Eventually, Sylvanos became corrupted and attempted to spread his forest across the lands of Aether."),
		msg("shuanshuan", 4, 99, "That's really sad. He only wanted to to protect his forest..."),
		msg("yi", 0, 34, "Only to lose himself in the process...If I don't stop him here, the entire land of Aether will be in danger!"),
		msg("ruyi", 0, 28, "Be conscious of the grass Sylvanos leaves in his wake. He can weaponise it against you, or transform himself into a beast to consume it in order to devour you."),
		msg("ruyi", 0, 33, "My Lord...I pray for your victory, for all of our sake."),
		msg("kuafu", 5, 83, "Don't you dare die out there, bro! There's no way you're getting beaten by some overgrown root."),
		msg("shuanshuan", 3, 160, "Please be careful, Yi."),
		msg("yi", 0, 5, "Time to cut away the rot and lay this mad god to rest!")
	];
	break;
	case CH_ELLIANA: //CH_ELLIANA
	codec_play = [
		msg("kuafu", 1, 0, "Huh? Why is there a Dragonsnake sitting on top of that machine?"),
		msg("ruyi", 0, 0, "That's Elliana. The machine she's on is a mech of her own design, designated YB-33."),
		msg("kuafu", 3, 71, "You mean to tell me she built that? By herself? Without hands? Not bad at all for a Dragonsnake!"),
		msg("yi", 0, 50, "Impressive, perhaps. Though from the look of it, that mech seems like it could explode at any moment."),
		msg("ruyi", 0, 9, "Your assessment is not without merit, my Lord."),
		msg("ruyi", 0, 11, "Her mech suffers stability issues, yet Elliana continues to pilot it regardless for the sole purpose of revenge."),
		msg("ruyi", 0, 10, "Before all of this, Elliana dreamed of flying. She applied to join the Air Armada and even built her own aircraft to qualify."),
		msg("ruyi", 0, 2, "She eventually passed their tests, but they rejected her because she was born without the ability to fly."),
		msg("kuafu", 5, 1, "What?! Those featherbrains turned away talent like that?! Absurd!"),
		msg("ruyi", 0, 12, "Eventually, Elliana found a partner willing to help develop her mech. Unbeknownst to them, she secretly weaponises it so she could annihilate the Air Armada."),
		msg("kuafu", 6, 100, "Perhaps I could offer some assistance to achieve that goal?"),
		msg("yi", 0, 39, "Do you really want to start a war with the Air Armada? Let's not get ourselves involved in a conflict that has nothing to do with us."),
		msg("kuafu", 5, 4, "Fine, but if those featherbrains come after us, they'll learn my name!"),
		msg("yi", 0, 49, "Calorie Crusher?"),
		msg("kuafu", 1, 57, "No!"),
		msg("yi", 0, 52, "Gorgeous Beefcake?"),
		msg("kuafu", 4, 25, "..."),
		msg("kuafu", 4, 98, "...You're doing this on purpose, aren't you?"),
		msg("yi", 0, 51, "I have no idea what you're talking about, Hammer of New Kunlun."),
	];
	break;
	case CH_SHOVEL_KNIGHT: //CH_SHOVEL_KNIGHT
	codec_play = [
		msg("yi", 0, 0, "My opponent is an armoured warrior wielding a shovel as a weapon. How odd..."),
		msg("kuafu", 1, 19, "A shovel? Wait..."),
		msg("kuafu", 3, 8, "Is that who I think it is...? It is! It's Shovel Knight!"),
		msg("yi", 0, 10, "...Who?"),
		msg("kuafu", 6, 34, "The legendary knight with the shovel! Have you seriously never heard of him, bro? He's a legend among legends!"),
		msg("yi", 0, 28, "...Abacus, what nonsense is Kuafu talking about?"),
		msg("ruyi", 0, 0, "For once, Lord Kuafu is correct. Shovel Knight is a renowned hero, celebrated by many for his noble deeds."),
		msg("shuanshuan", 1, 108, "He's a hero!? Wow! I always wanted to meet a hero!"),
		msg("ruyi", 0, 1, "Shovel Knight has journeyed through many distant lands and overcome numerous foes. Like yourself, my lord, he is a visitor to the land of Aether."),
		msg("yi", 0, 61, "So he isn't a native to this world either?"),
		msg("ruyi", 0, 11, "Correct. In fact, his journey bears several similarities to your own."),
		msg("yi", 0, 87, "And what similarities would those be?"),
		msg("ruyi", 0, 41, "Forgive me. Explaining them would be rather... unusually complicated."),
		msg("yi", 0, 70, "I see...I must admit, I wasn't expecting to cross paths with a legendary hero."),
		msg("yi", 0, 60, "And with all the tools he carries, he certainly looks formidable. But as long as I remain focused, then I'm sure to win."),
		msg("yi", 0, 52, "Still, he is a hero of great renown. I will give him an honourable fight. Abacus, gather as much data as you can during this battle"),
		msg("shuanshuan", 1, 15, "Hey, Yi. Do you think you could invite him to the Four Seasons Pavilion after the fight? I'd really like to meet a hero in person."),
		msg("yi", 0, 0, "Sure."),
		msg("kuafu", 0, 68, "While you're over there, could you ask Shovel Knight for his autograph for me?"),
		msg("yi", 0, 40, "Get it yourself.")
	];
	break;
	case CH_MOLLO: //CH_MOLLO
	codec_play = [
		msg("kuafu", 4, 13, "I-Is this guy a terrorist? He certainly looks like it with the bombs he's carrying..."),
		msg("ruyi", 0, 0, "That's Mollo, a revolutionary fighter from a dark future. His world is consumed by conflict, and he relies on explosives to survive."),
		msg("yi", 0, 63, "He's from the future as well? Did he arrive here using the same machine Clairen did?"),
		msg("ruyi", 0, 6, "The reason remains uncertain, my Lord. Mollo is merely one of several anomalies."),
		msg("ruyi", 0, 5, "There are other individuals who originate from different eras and realms, yet they arrived without triggering a paradox."),
		msg("ruyi", 0, 10, "My hypothesis suggests that this world may be exempt from the laws governing temporal causality."),
		msg("kuafu", 1, 27, "Geez, the land of Aether is sure is one strange place..."),
		msg("ruyi", 0, 13, "For now, let's focus back on Mollo. He is highly skilled with explosives, but heavily dependent on them."),
		msg("ruyi", 0, 33, "If you can turn his bombs against him, you will gain an advantage, my Lord."),
	];
	break;
	case CH_HODAN: //CH_HODAN
	codec_play = [
		msg("yi", 0, 1, "That creature bears a striking resemblance to an Apeman. Is there any possible relation?"),
		msg("ruyi", 0, 35, "My analysis indicates that his genetic makeup is closely related to that of an Apeman."),
		msg("ruyi", 0, 36, "His name is Hodan, a wandering sage who resides in the mountains and studies the art of elementalism."),
		msg("kuafu", 1, 64, "He's a sage? He certainly doesn't look like one."),
		msg("kuafu", 4, 66, "If anything, he looked like he lost his way to a bathhouse."),
		msg("kuafu", 3, 78, "And why is he sweating so much? It's grossing me out!"),
		msg("ruyi", 0, 9, "that is because of Hodan's elemental technique. By combining fire and water elements, he can generate sweat that amplifies his combat abilities."),
		msg("yi", 0, 12, "...Are you serious?"),
		msg("ruyi", 0, 43, "As unusual as it may sound, the technique is remarkably effective for him."),
		msg("kuafu", 5, 36, `"unusual"? That Apeman-alike is using his own sweat as a weapon! That's all levels of wrong!`),
		msg("ruyi", 0, 13, "Exercise caution, my Lord. When Hodan starts sweating, his attacks become considerably more dangerous."),
		msg("ruyi", 0, 29, "Leep your distance when he is about slams his fist to the ground. Failure to do so will leave you buried and vulnerable."),
		msg("kuafu", 4, 76, "You better take a shower when you get back. I'm not letting the Four Season Pavilion smell like Apeman-alike sweat and wet dirt!"),
	];
	break;
	case CH_POMME: //CH_POMME
	codec_play = [
		msg("kuafu", 3, 0, "Where is that alluring voice coming from?"),
		msg("ruyi", 0, 0, "That would be from Pomme, a renowned singer known for her performances."),
		msg("ruyi", 0, 42, "She uses her chords not only for artistic purposes, but she also weaponises them in combat."),
		msg("shuanshuan", 1, 1, "She sounds lovely!"),
		msg("kuafu", 0, 71, "She's certainly loud, if not captivating."),
		msg("kuafu", 6, 6, "Not quite on the level of Fengxian or the Fengs, but certainly something I could hear in the Empyrean District."),
		msg("shuanshuan", 3, 5, "She's almost as loud as Yi's snoring!"),
		msg("yi", 0, 39, "Surely I'm nowhere as loud as her..."),
		msg("kuafu", 6, 24, "He's not wrong, bro. Your snoring could even shake the heavens if it were any louder..."),
		msg("yi", 0, 38, "...I didn't quite catch that. Would you mind repeating yourself? Kuafu?"),
		msg("kuafu", 3, 19, "Uh..."),
		msg("kuafu", 6, 53, "what I mean is, your snoring definitely isn't loud. Even when you're around, I sleep just fine."),
		msg("shuanshuan", 3, 83, "Huh? Then why do you always plug bolts in your ears before you go to slee-"),
		msg("kuafu", 5, 124, "H-Hush, you little monkey!"),
		msg("yi", 0, 44, "..."),
		msg("ruyi", 0, 42, "...Returning to the topic. Pomme is extremely lightweight, which makes her simple to deal with. Utilise that to your advantage, my Lord."),
	];
	break;
	case CH_OLYMPIA: //CH_OLYMPIA
	codec_play = [
		msg("ruyi", 0, 0, "You're fighting Olympia, my lord. She's a wandering fighter from a distant land who travels the land in search of worthy opponents."),
		msg("yi", 0, 33, "I notice her gauntlet made out of crystals, that's... concerning."),
		msg("ruyi", 0, 11, "According to the available information, her people have spent generations mastering the manipulation of crystals and gemstones for combat."),
		msg("yi", 0, 28, "As long as she doesn't start growing crystals from every surface, I can tolerate with that."),
		msg("kuafu", 1, 22, "I've got to ask, what's your problem with crystals? You sounded unusually concerning about them. Don't you think you're overreacting a bit, bro?"),
		msg("yi", 0, 51, "If you were in my shoes, you would understand more easily. Then again, I doubt you could fit into them in the first place."),
		msg("kuafu", 4, 35, "How uncalled for!"),
		msg("ruyi", 0, 29, "What Lord Yi is trying to explain is that he had unfortunate encounters with crystals around New Kunlun."),
		msg("ruyi", 0, 10, "Fortunately, Olympia does not possess the ability to create crystals on surrounding surfaces. She prefers a more direct and honourable approach."),
		msg("yi", 0, 44, "Well that's reassuring..."),
		msg("ruyi", 0, 13, "However, she does have the ability to entrap you inside a crystal."),
		msg("ruyi", 0, 33, "Should that occur, a perfectly timed parry will redirect the crystal's effects and trap Olympia instead."),
	];
	break;
	case "1865940669": //CH_SANDBERT
	case CH_SANDBERT: //CH_SANDBERT
	codec_play = [
		msg("kuafu", 1, 19, "Is that a.... sandbag?"),
		msg("shuanshuan", 4, 35, "Did someone drop it by accident? I hope the owner is nearby so we can return it to them."),
		msg("yi", 0, 44, " Not sure...I don't see anyone else around beside me."),
		msg("yi", 0, 60, "I suppose I could take it back to the Four Seasons Pavilion and use it like a training bag."),
		msg("ruyi", 0, 7, "Lord Yi, wait! Please do not approach that sandbag! I am detecting extraordinary readings from it!"),
		msg("kuafu", 1, 20, " ...It's just a sandbag, Abacus. Does your system need a update?"),
		msg("kuafu", 3, 19, "...Huh?"),
		msg("kuafu", 3, 71, "W-What are these readings?!"),
		msg("yi", 0, 10, "What's going on?"),
		msg("ruyi", 0, 13, `That "sandbag" is Sandbert, one of the formidable fighters in the land of Aether, wielding an arsenal of unpredictable techniques.`),
		msg("yi", 0, 14, "What? You're saying this sandbag is sentient...and it can fight?"),
		msg("ruyi", 0, 9, "As far-fetched as it may sound, it is certainly the case, my lord."),
		msg("kuafu", 3, 79, "You've GOT to be kidding me. A sandbag is your opponent?!"),
		msg("kuafu", 3, 75, "Wait... Does that mean any object in Aether can become sentient? What's next? A box? A chair!? The toilet?!?!"),
		msg("kuafu", 4, 28, "I think I'm gonna lose sleep with all this thinking..."),
		msg("yi", 0, 48, "Relax, Kuafu. Besides, it doesn't matter."),
		msg("yi", 0, 52, "Whoever or whatever my opponent will be, it's all the same. If they stand in my way, then I will show them no mercy...")
	];
	break;
	
	default: //missing codec
	codec_play = array_clone(missing_codec);
	break;
}

#define msg(character, expression, voiceclip, text)
return {
	char: character,
	expr: expression,
	txt: text,
	clip: voiceclip
}