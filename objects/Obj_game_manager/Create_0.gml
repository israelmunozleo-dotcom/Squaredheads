/// @description Insert description here
// You can write your code in this editor
global.controlersEnabled=true
global.movingEnabled=true
global.jumpingEnabled=true
global.shootingEnabled=true
global.cloningEnabled=true
global.shiftingEnabled=true
global.visorEnabled=true
global.radarEnabled=true

global.key_wallet=0
global.cam_wallet=0
global.key_wallet_claimed=array_create(0)
global.cam_wallet_claimed=array_create(0)
global.equipped_skin=0
global.hero_sprite=Spr_hero
global.hero_tint=c_white


global.effectivness=0

global.MissionStatement1=true
global.MissionStatement2=false
global.MissionStatement3=false
global.MissionStatement4=false
global.MissionStatement5=false
global.MissionStatement6=false
global.MissionStatement7=false


global.but1=true
global.but2=false
global.but3=false
global.but4=false

global.but1p=true
global.but2p=false
global.but3p=false
global.but4p=false


///Locker stage

global.Stage_1=true
global.Stage_2=false
global.Stage_3=false
global.Stage_4=false
global.Stage_5=false
global.Stage_6=false
global.Stage_7=false
global.Stage_8=false

///Locker Levels
////////////////////////////////7scenario2
global.SC_1_1 = true;
global.SC_1_2 = false;
global.SC_1_3 = false;
global.SC_1_4 = false;
global.SC_1_5 = false;
global.SC_1_6 = false;
global.SC_1_7 = false;
global.SC_1_8 = false;
global.SC_1_9 = false;
global.SC_1_10 = false;
global.SC_1_11 = false;
global.SC_1_12 = false;
global.SC_1_13 = false;
global.SC_1_14 = false;
global.SC_1_15 = false;
global.SC_1_16 = false;
global.SC_1_17 = false;
global.SC_1_18 = false;
global.SC_1_19 = false;
global.SC_1_20 = false;
global.SC_1_21 = false;
global.SC_1_22 = false;
global.SC_1_23 = false;
global.SC_1_24 = false;
global.SC_1_25 = false;
global.SC_1_26 = false;
global.SC_1_27 = false;
global.SC_1_28 = false;
global.SC_1_29 = false;
global.SC_1_30 = false;
global.SC_1_31 = false;
global.SC_1_32 = false;
global.SC_1_33 = false;
global.SC_1_34 = false;
global.SC_1_35 = false;
global.SC_1_36 = false;
global.SC_1_37 = false;
global.SC_1_38 = false;
global.SC_1_39 = false;
global.SC_1_40 = false;
global.SC_1_41 = false;
global.SC_1_42 = false;
global.SC_1_43 = false;


/// SCENARIO SELECTION STATE
global.sc_index = 0; // 0-based (was but1sc = true)
global.stage_index = 0; // 0-based (was but1wrld = true)
/// which scenario buttons exist (order on screen)
global.sc_count = 43;
global.stage_count = 8;
/// scenario unlock flags (maps to SC_1_1, SC_1_2, SC_1_3)
global.sc_unlocked = [
    global.SC_1_1,
    global.SC_1_2,
    global.SC_1_3,
    global.SC_1_4,
    global.SC_1_5,
    global.SC_1_6,
    global.SC_1_7,
    global.SC_1_8,
    global.SC_1_9,
    global.SC_1_10,
    global.SC_1_11,
    global.SC_1_12,
    global.SC_1_13,
    global.SC_1_14,
    global.SC_1_15,
    global.SC_1_16,
    global.SC_1_17,
    global.SC_1_18,
    global.SC_1_19,
    global.SC_1_20,
	global.SC_1_21,
    global.SC_1_22,
	global.SC_1_23,
    global.SC_1_24,
	global.SC_1_25,
    global.SC_1_26,
	global.SC_1_27,
    global.SC_1_28,
	global.SC_1_29,
	global.SC_1_30,
	global.SC_1_31,
    global.SC_1_32,
	global.SC_1_33,
    global.SC_1_34,
	global.SC_1_35,
    global.SC_1_36,
	global.SC_1_37,
    global.SC_1_38,
	global.SC_1_39,
	global.SC_1_40,
    global.SC_1_41,
    global.SC_1_42,
    global.SC_1_43,

];
global.stage_unlocked = [
global.Stage_1,
global.Stage_2,
global.Stage_3,
global.Stage_4,
global.Stage_5,
global.Stage_6,
global.Stage_7,
global.Stage_8,   
];

/// scenario rooms (maps to Rm_A1, Rm_A2, Rm_A3)
global.sc_rooms = [
    Rm_A1,
    Rm_A2,
    Rm_A3,
    Rm_A4,
    Rm_A5,
    Rm_A6,
    Rm_A7,
    Rm_A8,
    Rm_A9,
    Rm_A10,
    Rm_A11,
    Rm_A12,
    Rm_A13,
    Rm_A14,
    Rm_A15,
    Rm_A16,
    Rm_A17,
    Rm_A18,
    Rm_A19,
    Rm_A20,
	  Rm_B1,
	Rm_B2,
    Rm_B3,
    Rm_B4,
    Rm_B5,
    Rm_B6,
    Rm_B7,
    Rm_B8,
    Rm_B9,
    Rm_B10,
    Rm_B11,
    Rm_B12,
    Rm_B13,
    Rm_B14,
    Rm_B15,
    Rm_B16,
    Rm_B17,
    Rm_B18,
    Rm_B19,
    Rm_B20,
    Rm_V120_1,
    Rm_V120_2,
    Rm_V120_3,
    
];











global.paused=false

global.esp=true
global.eng=false
global.chi=false
global.jap=false
global.russ=false
global.fre=false
global.ger=false
global.ita=false




///PROGRESSIVE SOUNDS
global.TapQTA=array_create(8)
global.TapQTA[0]=Snd_QTA_1
global.TapQTA[1]=Snd_QTA_2
global.TapQTA[2]=Snd_QTA_3
global.TapQTA[3]=Snd_QTA_4
global.TapQTA[4]=Snd_QTA_5
global.TapQTA[5]=Snd_QTA_6
global.TapQTA[6]=Snd_QTA_7
global.TapQTA[7]=Snd_QTA_8

global.Solids=array_create(8)
global.Solids[0]=Obj_block
global.Solids[1]=Obj_big
global.Solids[2]=Obj_block_mid
global.Solids[3]=Obj_block_big
global.Solids[4]=Obj_block_Lshape


global.damageItems=array_create(8)
global.damageItems[0]=Obj_laser_beam
global.damageItems[1]=Obj_laser_beam_broken
global.damageItems[2]=Obj_Boss_1_Body
global.damageItems[3]=Obj_bullet_boss

global.FxItems=array_create(8)
global.FxItems[0]=Obj_receiver



// 1
global.locked_cameras_A1 = false;
// 2
global.locked_cameras_A2 = false;
// 3
global.locked_cameras_A3 = false;
// 4
global.locked_cameras_A4 = false;
// 5
global.locked_cameras_A5 = false;
// 6
global.locked_cameras_A6 = false;
// 7
global.locked_cameras_A7 = false;
// 8
global.locked_cameras_A8 = false;
// 9
global.locked_cameras_A9 = false;
// 10
global.locked_cameras_A10 = false;
// 11
global.locked_cameras_A11 = false;
// 12
global.locked_cameras_A12 = false;
// 13
global.locked_cameras_A13 = false;
// 14
global.locked_cameras_A14 = false;
// 15
global.locked_cameras_A15 = false;
// 16
global.locked_cameras_A16 = false;
// 17
global.locked_cameras_A17 = false;
// 18
global.locked_cameras_A18 = false;
// 19
global.locked_cameras_A19 = false;
// 20
global.locked_cameras_A20 = false;



// 1
global.locked_keys_A1 = false;
// 2
global.locked_keys_A2 = false;
// 3
global.locked_keys_A3 = false;
// 4
global.locked_keys_A4 = false;
// 5
global.locked_keys_A5 = false;
// 6
global.locked_keys_A6 = false;
// 7
global.locked_keys_A7 = false;
// 8
global.locked_keys_A8 = false;
// 9
global.locked_keys_A9 = false;
// 10
global.locked_keys_A10 = false;
// 11
global.locked_keys_A11 = false;
// 12
global.locked_keys_A12 = false;
// 13
global.locked_keys_A13 = false;
// 14
global.locked_keys_A14 = false;
// 15
global.locked_keys_A15 = false;
// 16
global.locked_keys_A16 = false;
// 17
global.locked_keys_A17 = false;
// 18
global.locked_keys_A18 = false;
// 19
global.locked_keys_A19 = false;
// 20
global.locked_keys_A20 = false;


global.timeStarted=false
global.last_time_A1=0;  global.time_to_beat_A1=10*1000;
global.last_time_A2=0;  global.time_to_beat_A2=10*1000;
global.last_time_A3=0;  global.time_to_beat_A3=10*1000;
global.last_time_A4=0;  global.time_to_beat_A4=10*1000;
global.last_time_A5=0;  global.time_to_beat_A5=10*1000;
global.last_time_A6=0;  global.time_to_beat_A6=10*1000;
global.last_time_A7=0;  global.time_to_beat_A7=10*1000;
global.last_time_A8=0;  global.time_to_beat_A8=10*1000;
global.last_time_A9=0;  global.time_to_beat_A9=10*1000;
global.last_time_A10=0; global.time_to_beat_A10=10*1000;
global.last_time_A11=0; global.time_to_beat_A11=10*1000;
global.last_time_A12=0; global.time_to_beat_A12=10*1000;
global.last_time_A13=0; global.time_to_beat_A13=10*1000;
global.last_time_A14=0; global.time_to_beat_A14=10*1000;
global.last_time_A15=0; global.time_to_beat_A15=10*1000;
global.last_time_A16=0; global.time_to_beat_A16=10*1000;
global.last_time_A17=0; global.time_to_beat_A17=10*1000;
global.last_time_A18=0; global.time_to_beat_A18=10*1000;
global.last_time_A19=0; global.time_to_beat_A19=10*1000;
global.last_time_A20=0; global.time_to_beat_A20=10*1000;

// 1
global.locked_time_A1 = false;
// 2
global.locked_time_A2 = false;
// 3
global.locked_time_A3 = false;
// 4
global.locked_time_A4 = false;
// 5
global.locked_time_A5 = false;
// 6
global.locked_time_A6 = false;
// 7
global.locked_time_A7 = false;
// 8
global.locked_time_A8 = false;
// 9
global.locked_time_A9 = false;
// 10
global.locked_time_A10 = false;
// 11
global.locked_time_A11 = false;
// 12
global.locked_time_A12 = false;
// 13
global.locked_time_A13 = false;
// 14
global.locked_time_A14 = false;
// 15
global.locked_time_A15 = false;
// 16
global.locked_time_A16 = false;
// 17
global.locked_time_A17 = false;
// 18
global.locked_time_A18 = false;
// 19
global.locked_time_A19 = false;
// 20
global.locked_time_A20 = false;


global.total_clones_A1=0;  global.max_clones_A1=1;
global.total_clones_A2=0;  global.max_clones_A2=2;
global.total_clones_A3=0;  global.max_clones_A3=3;
global.total_clones_A4=0;  global.max_clones_A4=4;
global.total_clones_A5=0;  global.max_clones_A5=2;
global.total_clones_A6=0;  global.max_clones_A6=5;
global.total_clones_A7=0;  global.max_clones_A7=4;
global.total_clones_A8=0;  global.max_clones_A8=5;
global.total_clones_A9=0;  global.max_clones_A9=6;
global.total_clones_A10=0; global.max_clones_A10=5;
global.total_clones_A11=0; global.max_clones_A11=5;
global.total_clones_A12=0; global.max_clones_A12=2;
global.total_clones_A13=0; global.max_clones_A13=3;
global.total_clones_A14=0; global.max_clones_A14=1;
global.total_clones_A15=0; global.max_clones_A15=4;
global.total_clones_A16=0; global.max_clones_A16=2;
global.total_clones_A17=0; global.max_clones_A17=3;
global.total_clones_A18=0; global.max_clones_A18=4;
global.total_clones_A19=0; global.max_clones_A19=4;
global.total_clones_A20=0; global.max_clones_A20=3;

// 1
global.locked_clones_A1 = false;
// 2
global.locked_clones_A2 = false;
// 3
global.locked_clones_A3 = false;
// 4
global.locked_clones_A4 = false;
// 5
global.locked_clones_A5 = false;
// 6
global.locked_clones_A6 = false;
// 7
global.locked_clones_A7 = false;
// 8
global.locked_clones_A8 = false;
// 9
global.locked_clones_A9 = false;
// 10
global.locked_clones_A10 = false;
// 11
global.locked_clones_A11 = false;
// 12
global.locked_clones_A12 = false;
// 13
global.locked_clones_A13 = false;
// 14
global.locked_clones_A14 = false;
// 15
global.locked_clones_A15 = false;
// 16
global.locked_clones_A16 = false;
// 17
global.locked_clones_A17 = false;
// 18
global.locked_clones_A18 = false;
// 19
global.locked_clones_A19 = false;
// 20
global.locked_clones_A20 = false;


global.rating_medal=array_create(5)
global.rating_medal[0]=Spr_medal_no
global.rating_medal[1]=Spr_medal_C
global.rating_medal[2]=Spr_medal_B
global.rating_medal[3]=Spr_medal_A
global.rating_medal[4]=Spr_medal_S

global.points_A1=0
global.points_A2=0
global.points_A3=0
global.points_A4=0
global.points_A5=0
global.points_A6=0
global.points_A7=0
global.points_A8=0
global.points_A9=0
global.points_A10=0
global.points_A11=0
global.points_A12=0
global.points_A13=0
global.points_A14=0
global.points_A15=0
global.points_A16=0
global.points_A17=0
global.points_A18=0
global.points_A20=0
global.points_A20=0


// 1
global.rating_A1 =0
// 2
global.rating_A2 = 0
// 3
global.rating_A3 = 0
// 4
global.rating_A4 = 0
// 5
global.rating_A5 =0
// 6
global.rating_A6 = 0
// 7
global.rating_A7 =0
// 8
global.rating_A8 = 0
// 9
global.rating_A9 = 0
// 10
global.rating_A10 = 0
// 11
global.rating_A11 = 0
// 12
global.rating_A12 = 0
// 13
global.rating_A13 = 0
// 14
global.rating_A14 = 0
// 15
global.rating_A15 = 0
// 16
global.rating_A16 = 0
// 17
global.rating_A17 = 0
// 18
global.rating_A18 = 0
// 19
global.rating_A19 = 0
// 20
global.rating_A20 = 0




global.nextRoomOk=false
global.redoRoomOk=false


enum PlayerState{ /*valores específicos dentro de aquí*/ 
	Iddle,
	Moving,
	Jumping,
	StartQuantum,
	Quantum,
	FinishQuantum,
	Merge,
	Death,
}



enum EnemyState{ /*valores específicos dentro de aquí*/ 
	Disabled,
	Iddle,
	Moving,
	Jumping,
	Damaged,
	Shooting,
	Shielded,
	Vulnerable,
	Dropping,
	Death,
	
	
}
enum GunState{ /*valores específicos dentro de aquí*/ 
	State1,
	State2,
	State3,
	State4,
	State5,
	
	
}
enum EnemyGunState{ /*valores específicos dentro de aquí*/ 
	State1,
	State2,
	State3,
	State4,
	State5,
	
	
}


enum BigStructureState{
	Peace,
	Changing,
	Changed
	
	
	
}


enum ButtonSource{
	KeysAndMouse,
	Controller
	
	
}

enum ButtonType{
	ChooseChapter,
	Options,
	Liberation,
	ExitGame,
	
	
	
	
}

enum ButtonTypePause{
	Continue,
	Retry,
	Liberation,
	BackToMenu,
	
	
	
}
enum ButtonTypeHold{
	ExitGame,
	BackToMenu,
	BackToStage	
}
enum ButtonTypeStage{
	RB,
	LB,
}

enum ButtonTypeScenario {
    Scenario1,
    Scenario2,
    Scenario3,
    Scenario4,
    Scenario5,
    Scenario6,
    Scenario7,
    Scenario8,
    Scenario9,
    Scenario10,
    Scenario11,
    Scenario12,
    Scenario13,
    Scenario14,
    Scenario15,
    Scenario16,
    Scenario17,
    Scenario18,
    Scenario19,
    Scenario20,
    Scenario21,
    Scenario22,
    Scenario23,
    Scenario24,
    Scenario25,
    Scenario26,
    Scenario27,
    Scenario28,
    Scenario29,
    Scenario30,
    Scenario31,
    Scenario32,
    Scenario33,
    Scenario34,
    Scenario35,
    Scenario36,
    Scenario37,
    Scenario38,
    Scenario39,
    Scenario40,
}

