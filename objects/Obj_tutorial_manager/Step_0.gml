/// @description Insert description here
// You can write your code in this editor
Script_pause_system()
if global.nextRoomOk{
if !audio_is_playing(Snd_next_room){
				audio_play_sound(Snd_next_room,1,false)
	}
		room_goto(selectedRoom)
		global.nextRoomOk=false
		}if global.redoRoomOk{
			if !audio_is_playing(Snd_next_room){
				audio_play_sound(Snd_next_room,1,false)
	}
		room_restart()	
		global.redoRoomOk=false
		}