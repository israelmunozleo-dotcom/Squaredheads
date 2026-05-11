/// @description Insert description here
// You can write your code in this editor
var rm_exception = Rm_A20
if Obj_hero.myState=PlayerState.Death &&  !rm_exception{
	time_ms=0
}
if global.timeStarted{
time_ms += delta_time / 1000; // convert microseconds to milliseconds
}
	clones=global.current_clones
switch (room) {

    case Rm_A1:
        global.new_time_A1 = time_ms;
        myRoom = "1-1";
	
    break;

    case Rm_A2:
        global.new_time_A2 = time_ms;
        myRoom = "1-2";
    break;

    case Rm_A3:
        global.new_time_A3 = time_ms;
        myRoom = "1-3";
    break;

    case Rm_A4:
        global.new_time_A4 = time_ms;
        myRoom = "1-4";
    break;

    case Rm_A5:
        global.new_time_A5 = time_ms;
        myRoom = "1-5";
    break;

    case Rm_A6:
        global.new_time_A6 = time_ms;
        myRoom = "1-6";
    break;

    case Rm_A7:
        global.new_time_A7 = time_ms;
        myRoom = "1-7";
    break;

    case Rm_A8:
        global.new_time_A8 = time_ms;
        myRoom = "1-8";
    break;

    case Rm_A9:
        global.new_time_A9 = time_ms;
        myRoom = "1-9";
    break;

    case Rm_A10:
        global.new_time_A10 = time_ms;
        myRoom = "1-10";
    break;

    case Rm_A11:
        global.new_time_A11 = time_ms;
        myRoom = "1-11";
    break;

    case Rm_A12:
        global.new_time_A12 = time_ms;
        myRoom = "1-12";
    break;

    case Rm_A13:
        global.new_time_A13 = time_ms;
        myRoom = "1-13";
    break;

    case Rm_A14:
        global.new_time_A14 = time_ms;
        myRoom = "1-14";
    break;

    case Rm_A15:
        global.new_time_A15 = time_ms;
        myRoom = "1-15";
    break;

    case Rm_A16:
        global.new_time_A16 = time_ms;
        myRoom = "1-16";
    break;

    case Rm_A17:
        global.new_time_A17 = time_ms;
        myRoom = "1-17";
    break;

    case Rm_A18:
        global.new_time_A18 = time_ms;
        myRoom = "1-18";
    break;

    case Rm_A19:
        global.new_time_A19 = time_ms;
        myRoom = "1-19";
    break;

    case Rm_A20:
        global.new_time_A20 = time_ms;
        myRoom = "1-20";
    break;
}

