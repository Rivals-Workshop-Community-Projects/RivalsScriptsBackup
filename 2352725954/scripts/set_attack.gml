switch (attack){
    
    case AT_NSPECIAL:
        if(specialnums[0] == 1){
            attack = AT_NSPECIAL_2 //changes Neutral B to Shuriken of Light
        }else if(specialnums[0] == 2){
            attack = AT_NSPECIAL_3 //changes Neutral B to Blurring Blade
        }
        break;

    case AT_FSPECIAL:
        if(specialnums[1] == 1){
            attack = AT_FSPECIAL_2 //changes Side B to Gale Stab
        }else if(specialnums[1] == 2){
            attack = AT_FSPECIAL_3 //changes Side B to Chakram
        }
        break;

    case AT_USPECIAL:
        if(specialnums[2] == 1){
            attack = AT_USPECIAL_2 //changes Up B to Skyward Slash Dash
        }else if(specialnums[2] == 2){
            attack = AT_USPECIAL_3 //changes Up B to Hero's Spin
        }
        break;

    case AT_DSPECIAL:
        if(specialnums[3] == 1){
            attack = AT_DSPECIAL_2 //changes Down B to Reversal Slash
        }else if(specialnums[3] == 2){
            attack = AT_DSPECIAL_3 //changes Down B to Power Thrust
        }
        break;

}