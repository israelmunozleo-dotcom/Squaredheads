// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_save_progress(){
	
ini_open("levels_1.ini");

    for (var i = 0; i < global.sc_count; i++) {
        ini_write_real(
            "levels_1",
            "SC_1_" + string(i + 1),
            global.sc_unlocked[i]
        );
    }

    ini_close();
	
	ini_open("keys.ini");

for (var i = 0; i < array_length(global.KeyNumber); i++)
{
    ini_write_real("keys","A"+string(i),global.KeyNumber[i]);
}

ini_close();
///KEYCHECK


	ini_open("cams.ini");

for (var i = 0; i < array_length(global.CamNumber); i++)
{
    ini_write_real("cams","A"+string(i),global.CamNumber[i]);
}

ini_close();


switch (room) {

case Rm_A1:
    if (global.last_time_A1 == 0)
        global.last_time_A1 = global.new_time_A1;
 else if (global.new_time_A1 < global.last_time_A1)
        global.last_time_A1 = global.new_time_A1;
		

    ini_open("times.ini");
    ini_write_real("times","A1",global.last_time_A1);
    ini_close();
	



break;

case Rm_A2:
    if (global.last_time_A2 == 0)
        global.last_time_A2 = global.new_time_A2;
    else if (global.new_time_A2 < global.last_time_A2)
        global.last_time_A2 = global.new_time_A2;

    ini_open("times.ini");
    ini_write_real("times","A2",global.last_time_A2);
    ini_close();
break;

case Rm_A3:
    if (global.last_time_A3 == 0)
        global.last_time_A3 = global.new_time_A3;
    else if (global.new_time_A3 < global.last_time_A3)
        global.last_time_A3 = global.new_time_A3;

    ini_open("times.ini");
    ini_write_real("times","A3",global.last_time_A3);
    ini_close();
break;

case Rm_A4:
    if (global.last_time_A4 == 0)
        global.last_time_A4 = global.new_time_A4;
    else if (global.new_time_A4 < global.last_time_A4)
        global.last_time_A4 = global.new_time_A4;

    ini_open("times.ini");
    ini_write_real("times","A4",global.last_time_A4);
    ini_close();
break;

case Rm_A5:
    if (global.last_time_A5 == 0)
        global.last_time_A5 = global.new_time_A5;
    else if (global.new_time_A5 < global.last_time_A5)
        global.last_time_A5 = global.new_time_A5;

    ini_open("times.ini");
    ini_write_real("times","A5",global.last_time_A5);
    ini_close();
break;

case Rm_A6:
    if (global.last_time_A6 == 0)
        global.last_time_A6 = global.new_time_A6;
    else if (global.new_time_A6 < global.last_time_A6)
        global.last_time_A6 = global.new_time_A6;

    ini_open("times.ini");
    ini_write_real("times","A6",global.last_time_A6);
    ini_close();
break;

case Rm_A7:
    if (global.last_time_A7 == 0)
        global.last_time_A7 = global.new_time_A7;
    else if (global.new_time_A7 < global.last_time_A7)
        global.last_time_A7 = global.new_time_A7;

    ini_open("times.ini");
    ini_write_real("times","A7",global.last_time_A7);
    ini_close();
break;

case Rm_A8:
    if (global.last_time_A8 == 0)
        global.last_time_A8 = global.new_time_A8;
    else if (global.new_time_A8 < global.last_time_A8)
        global.last_time_A8 = global.new_time_A8;

    ini_open("times.ini");
    ini_write_real("times","A8",global.last_time_A8);
    ini_close();
break;

case Rm_A9:
    if (global.last_time_A9 == 0)
        global.last_time_A9 = global.new_time_A9;
    else if (global.new_time_A9 < global.last_time_A9)
        global.last_time_A9 = global.new_time_A9;

    ini_open("times.ini");
    ini_write_real("times","A9",global.last_time_A9);
    ini_close();
break;

case Rm_A10:
    if (global.last_time_A10 == 0)
        global.last_time_A10 = global.new_time_A10;
    else if (global.new_time_A10 < global.last_time_A10)
        global.last_time_A10 = global.new_time_A10;

    ini_open("times.ini");
    ini_write_real("times","A10",global.last_time_A10);
    ini_close();
break;

case Rm_A11:
    if (global.last_time_A11 == 0)
        global.last_time_A11 = global.new_time_A11;
    else if (global.new_time_A11 < global.last_time_A11)
        global.last_time_A11 = global.new_time_A11;

    ini_open("times.ini");
    ini_write_real("times","A11",global.last_time_A11);
    ini_close();
break;

case Rm_A12:
    if (global.last_time_A12 == 0)
        global.last_time_A12 = global.new_time_A12;
    else if (global.new_time_A12 < global.last_time_A12)
        global.last_time_A12 = global.new_time_A12;

    ini_open("times.ini");
    ini_write_real("times","A12",global.last_time_A12);
    ini_close();
break;

case Rm_A13:
    if (global.last_time_A13 == 0)
        global.last_time_A13 = global.new_time_A13;
    else if (global.new_time_A13 < global.last_time_A13)
        global.last_time_A13 = global.new_time_A13;

    ini_open("times.ini");
    ini_write_real("times","A13",global.last_time_A13);
    ini_close();
break;

case Rm_A14:
    if (global.last_time_A14 == 0)
        global.last_time_A14 = global.new_time_A14;
    else if (global.new_time_A14 < global.last_time_A14)
        global.last_time_A14 = global.new_time_A14;

    ini_open("times.ini");
    ini_write_real("times","A14",global.last_time_A14);
    ini_close();
break;

case Rm_A15:
    if (global.last_time_A15 == 0)
        global.last_time_A15 = global.new_time_A15;
    else if (global.new_time_A15 < global.last_time_A15)
        global.last_time_A15 = global.new_time_A15;

    ini_open("times.ini");
    ini_write_real("times","A15",global.last_time_A15);
    ini_close();
break;

case Rm_A16:
    if (global.last_time_A16 == 0)
        global.last_time_A16 = global.new_time_A16;
    else if (global.new_time_A16 < global.last_time_A16)
        global.last_time_A16 = global.new_time_A16;

    ini_open("times.ini");
    ini_write_real("times","A16",global.last_time_A16);
    ini_close();
break;

case Rm_A17:
    if (global.last_time_A17 == 0)
        global.last_time_A17 = global.new_time_A17;
    else if (global.new_time_A17 < global.last_time_A17)
        global.last_time_A17 = global.new_time_A17;

    ini_open("times.ini");
    ini_write_real("times","A17",global.last_time_A17);
    ini_close();
break;

case Rm_A18:
    if (global.last_time_A18 == 0)
        global.last_time_A18 = global.new_time_A18;
    else if (global.new_time_A18 < global.last_time_A18)
        global.last_time_A18 = global.new_time_A18;

    ini_open("times.ini");
    ini_write_real("times","A18",global.last_time_A18);
    ini_close();
break;

case Rm_A19:
    if (global.last_time_A19 == 0)
        global.last_time_A19 = global.new_time_A19;
    else if (global.new_time_A19 < global.last_time_A19)
        global.last_time_A19 = global.new_time_A19;

    ini_open("times.ini");
    ini_write_real("times","A19",global.last_time_A19);
    ini_close();
break;

case Rm_A20:
    if (global.last_time_A20 == 0)
        global.last_time_A20 = global.new_time_A20;
    else if (global.new_time_A20 < global.last_time_A20)
        global.last_time_A20 = global.new_time_A20;

    ini_open("times.ini");
    ini_write_real("times","A20",global.last_time_A20);
    ini_close();
break;

}


switch (room) {


// 1
case Rm_A1:

    if (global.current_clones != global.max_clones_A1 && !global.locked_clones_A1) {
    global.total_clones_A1 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A1",global.total_clones_A1);
    ini_close();
}
else if (global.current_clones == global.max_clones_A1 && !global.locked_clones_A1) {
    global.total_clones_A1 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A1",global.total_clones_A1);
    ini_close();
}
	

break;

// 2
case Rm_A2:
if (global.current_clones != global.max_clones_A2 && !global.locked_clones_A2) {
    global.total_clones_A2 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A2",global.total_clones_A2);
    ini_close();
}
else if (global.current_clones == global.max_clones_A2 && !global.locked_clones_A2) {
    global.total_clones_A2 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A2",global.total_clones_A2);
    ini_close();
}
break;

// 3
case Rm_A3:
if (global.current_clones != global.max_clones_A3 && !global.locked_clones_A3) {
    global.total_clones_A3 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A3",global.total_clones_A3);
    ini_close();
}
else if (global.current_clones == global.max_clones_A3 && !global.locked_clones_A3) {
    global.total_clones_A3 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A3",global.total_clones_A3);
    ini_close();
}
break;

// 4
case Rm_A4:
if (global.current_clones != global.max_clones_A4 && !global.locked_clones_A4) {
    global.total_clones_A4 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A4",global.total_clones_A4);
    ini_close();
}
else if (global.current_clones == global.max_clones_A4 && !global.locked_clones_A4) {
    global.total_clones_A4 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A4",global.total_clones_A4);

    ini_close();
}
break;

// 5
case Rm_A5:
if (global.current_clones != global.max_clones_A5 && !global.locked_clones_A5) {
    global.total_clones_A5 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A5",global.total_clones_A5);
    ini_close();
}
else if (global.current_clones == global.max_clones_A5 && !global.locked_clones_A5) {
    global.total_clones_A5 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A5",global.total_clones_A5);

    ini_close();
}
break;

// 6
case Rm_A6:
if (global.current_clones != global.max_clones_A6 && !global.locked_clones_A6) {
    global.total_clones_A6 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A6",global.total_clones_A6);
    ini_close();
}
else if (global.current_clones == global.max_clones_A6 && !global.locked_clones_A6) {
    global.total_clones_A6 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A6",global.total_clones_A6);

    ini_close();
}
break;

// 7
case Rm_A7:
if (global.current_clones != global.max_clones_A7 && !global.locked_clones_A7) {
    global.total_clones_A7 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A7",global.total_clones_A7);
    ini_close();
}
else if (global.current_clones == global.max_clones_A7 && !global.locked_clones_A7) {
    global.total_clones_A7 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A7",global.total_clones_A7);
    ini_close();
}
break;

// 8
case Rm_A8:
if (global.current_clones != global.max_clones_A8 && !global.locked_clones_A8) {
    global.total_clones_A8 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A8",global.total_clones_A8);
    ini_close();
}
else if (global.current_clones == global.max_clones_A8 && !global.locked_clones_A8) {
    global.total_clones_A8 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A8",global.total_clones_A8);

    ini_close();
}
break;

// 9
case Rm_A9:
if (global.current_clones != global.max_clones_A9 && !global.locked_clones_A9) {
    global.total_clones_A9 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A9",global.total_clones_A9);
    ini_close();
}
else if (global.current_clones == global.max_clones_A9 && !global.locked_clones_A9) {
    global.total_clones_A9 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A9",global.total_clones_A9);

    ini_close();
}
break;

// 10
case Rm_A10:
if (global.current_clones != global.max_clones_A10 && !global.locked_clones_A10) {
    global.total_clones_A10 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A10",global.total_clones_A10);
    ini_close();
}
else if (global.current_clones == global.max_clones_A10 && !global.locked_clones_A10) {
    global.total_clones_A10 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A10",global.total_clones_A10);
 
    ini_close();
}
break;

// 11
case Rm_A11:
if (global.current_clones != global.max_clones_A11 && !global.locked_clones_A11) {
    global.total_clones_A11 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A11",global.total_clones_A11);
    ini_close();
}
else if (global.current_clones == global.max_clones_A11 && !global.locked_clones_A11) {
    global.total_clones_A11 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A11",global.total_clones_A11);

    ini_close();
}
break;

// 12
case Rm_A12:
if (global.current_clones != global.max_clones_A12 && !global.locked_clones_A12) {
    global.total_clones_A12 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A12",global.total_clones_A12);
    ini_close();
}
else if (global.current_clones == global.max_clones_A12 && !global.locked_clones_A12) {
    global.total_clones_A12 = global.current_clones;
  
    ini_open("clones.ini");
    ini_write_real("clones","A12",global.total_clones_A12);

    ini_close();
}
break;

// 13
case Rm_A13:
if (global.current_clones != global.max_clones_A13 && !global.locked_clones_A13) {
    global.total_clones_A13 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A13",global.total_clones_A13);
    ini_close();
}
else if (global.current_clones == global.max_clones_A13 && !global.locked_clones_A13) {
    global.total_clones_A13 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A13",global.total_clones_A13);

    ini_close();
}
break;

// 14
case Rm_A14:
if (global.current_clones != global.max_clones_A14 && !global.locked_clones_A14) {
    global.total_clones_A14 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A14",global.total_clones_A14);
    ini_close();
}
else if (global.current_clones == global.max_clones_A14 && !global.locked_clones_A14) {
    global.total_clones_A14 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A14",global.total_clones_A14);

    ini_close();
}
break;

// 15
case Rm_A15:
if (global.current_clones != global.max_clones_A15 && !global.locked_clones_A15) {
    global.total_clones_A15 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A15",global.total_clones_A15);
    ini_close();
}
else if (global.current_clones == global.max_clones_A15 && !global.locked_clones_A15) {
    global.total_clones_A15 = global.current_clones;
  
    ini_open("clones.ini");
    ini_write_real("clones","A15",global.total_clones_A15);

    ini_close();
}
break;

// 16
case Rm_A16:
if (global.current_clones != global.max_clones_A16 && !global.locked_clones_A16) {
    global.total_clones_A16 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A16",global.total_clones_A16);
    ini_close();
}
else if (global.current_clones == global.max_clones_A16 && !global.locked_clones_A16) {
    global.total_clones_A16 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A16",global.total_clones_A16);

    ini_close();
}
break;

// 17
case Rm_A17:
if (global.current_clones != global.max_clones_A17 && !global.locked_clones_A17) {
    global.total_clones_A17 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A17",global.total_clones_A17);
    ini_close();
}
else if (global.current_clones == global.max_clones_A17 && !global.locked_clones_A17) {
    global.total_clones_A17 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A17",global.total_clones_A17);

    ini_close();
}
break;

// 18
case Rm_A18:
if (global.current_clones != global.max_clones_A18 && !global.locked_clones_A18) {
    global.total_clones_A18 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A18",global.total_clones_A18);
    ini_close();
}
else if (global.current_clones == global.max_clones_A18 && !global.locked_clones_A18) {
    global.total_clones_A18 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A18",global.total_clones_A18);

    ini_close();
}
break;

// 19
case Rm_A19:
if (global.current_clones != global.max_clones_A19 && !global.locked_clones_A19) {
    global.total_clones_A19 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A19",global.total_clones_A19);
    ini_close();
}
else if (global.current_clones == global.max_clones_A19 && !global.locked_clones_A19) {
    global.total_clones_A19 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A19",global.total_clones_A19);

    ini_close();
}
break;

// 20
case Rm_A20:
if (global.current_clones != global.max_clones_A20 && !global.locked_clones_A20) {
    global.total_clones_A20 = global.current_clones;
    ini_open("clones.ini");
    ini_write_real("clones","A20",global.total_clones_A20);
    ini_close();
}
else if (global.current_clones == global.max_clones_A20 && !global.locked_clones_A20) {
    global.total_clones_A20 = global.current_clones;

    ini_open("clones.ini");
    ini_write_real("clones","A20",global.total_clones_A20);

    ini_close();
}
break;


}


Script_save_ratings()

}
