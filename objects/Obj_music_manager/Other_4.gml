switch (room) {
	
	case Rm_MainMenu:
    case Rm_Select_stage_1:
    case Rm_Select_stage_2:
	
	   if (audio_is_playing(Snd_Ost_scenario_1)) {
            audio_stop_sound(Snd_Ost_scenario_1);
        }
		    if (audio_is_playing(Snd_ost_boss_1)) {
            audio_stop_sound(Snd_ost_boss_1);
        }
	   if (audio_is_playing(Snd_Ost_scenario_2)) {
            audio_stop_sound(Snd_Ost_scenario_2);
        }

        if (!audio_is_playing(Snd_Ost_menumusic)) {
            audio_play_sound(Snd_Ost_menumusic, 1, true);
        }
		
    break;
	
    case Rm_A1:
    case Rm_A2:
    case Rm_A3:
    case Rm_A4:
    case Rm_A5:
    case Rm_A6:
    case Rm_A7:
    case Rm_A8:
    case Rm_A9:
    case Rm_A10:
    case Rm_A11:
    case Rm_A12:
    case Rm_A13:
    case Rm_A14:
    case Rm_A15:
    case Rm_A16:
    case Rm_A17:
    case Rm_A18:
    case Rm_A19:

        if (audio_is_playing(Snd_Ost_menumusic)) {
            audio_stop_sound(Snd_Ost_menumusic);
        }

        if (!audio_is_playing(Snd_Ost_scenario_1)) {
            audio_play_sound(Snd_Ost_scenario_1, 1, true);
        }
    break;
	
	
    case Rm_A20:

        if (audio_is_playing(Snd_Ost_menumusic)) {
            audio_stop_sound(Snd_Ost_menumusic);
        }

        if (audio_is_playing(Snd_Ost_scenario_1)) {
            audio_stop_sound(Snd_Ost_scenario_1);
        }

        if (!audio_is_playing(Snd_ost_boss_1)) {
            audio_play_sound(Snd_ost_boss_1, 1, true);
        }
    break;
	
	
	   case Rm_B1:
    case Rm_B2:
    case Rm_B3:
    case Rm_B4:
    case Rm_B5:
    case Rm_B6:
    case Rm_B7:
    case Rm_B8:
    case Rm_B9:
    case Rm_B10:
    case Rm_B11:
    case Rm_B12:
    case Rm_B13:
    case Rm_B14:
    case Rm_B15:
    case Rm_B16:
    case Rm_B17:
    case Rm_B18:
    case Rm_B19:

        if (audio_is_playing(Snd_Ost_menumusic)) {
            audio_stop_sound(Snd_Ost_menumusic);
        }
        if (audio_is_playing(Snd_ost_boss_1)) {
            audio_stop_sound(Snd_ost_boss_1);
        }

        if (!audio_is_playing(Snd_Ost_scenario_2)) {
            audio_play_sound(Snd_Ost_scenario_2, 1, true);
        }
    break;
	
}
