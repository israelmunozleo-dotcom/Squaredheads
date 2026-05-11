function Script_load_clones(){



    if (file_exists("clones.ini")) {
        ini_open("clones.ini");

// 1
global.total_clones_A1  = ini_read_real("clones","A1",  global.total_clones_A1);
// 2
global.total_clones_A2  = ini_read_real("clones","A2",  global.total_clones_A2);
// 3
global.total_clones_A3  = ini_read_real("clones","A3",  global.total_clones_A3);
// 4
global.total_clones_A4  = ini_read_real("clones","A4",  global.total_clones_A4);
// 5
global.total_clones_A5  = ini_read_real("clones","A5",  global.total_clones_A5);
// 6
global.total_clones_A6  = ini_read_real("clones","A6",  global.total_clones_A6);
// 7
global.total_clones_A7  = ini_read_real("clones","A7",  global.total_clones_A7);
// 8
global.total_clones_A8  = ini_read_real("clones","A8",  global.total_clones_A8);
// 9
global.total_clones_A9  = ini_read_real("clones","A9",  global.total_clones_A9);
// 10
global.total_clones_A10 = ini_read_real("clones","A10", global.total_clones_A10);
// 11
global.total_clones_A11 = ini_read_real("clones","A11", global.total_clones_A11);
// 12
global.total_clones_A12 = ini_read_real("clones","A12", global.total_clones_A12);
// 13
global.total_clones_A13 = ini_read_real("clones","A13", global.total_clones_A13);
// 14
global.total_clones_A14 = ini_read_real("clones","A14", global.total_clones_A14);
// 15
global.total_clones_A15 = ini_read_real("clones","A15", global.total_clones_A15);
// 16
global.total_clones_A16 = ini_read_real("clones","A16", global.total_clones_A16);
// 17
global.total_clones_A17 = ini_read_real("clones","A17", global.total_clones_A17);
// 18
global.total_clones_A18 = ini_read_real("clones","A18", global.total_clones_A18);
// 19
global.total_clones_A19 = ini_read_real("clones","A19", global.total_clones_A19);
// 20
global.total_clones_A20 = ini_read_real("clones","A20", global.total_clones_A20);


// 1
global.locked_clones_A1 = ini_read_real("clones","A1_LOCKED", global.locked_clones_A1);
// 2
global.locked_clones_A2 = ini_read_real("clones","A2_LOCKED", global.locked_clones_A2);
// 3
global.locked_clones_A3 = ini_read_real("clones","A3_LOCKED", global.locked_clones_A3);
// 4
global.locked_clones_A4 = ini_read_real("clones","A4_LOCKED", global.locked_clones_A4);
// 5
global.locked_clones_A5 = ini_read_real("clones","A5_LOCKED", global.locked_clones_A5);
// 6
global.locked_clones_A6 = ini_read_real("clones","A6_LOCKED", global.locked_clones_A6);
// 7
global.locked_clones_A7 = ini_read_real("clones","A7_LOCKED", global.locked_clones_A7);
// 8
global.locked_clones_A8 = ini_read_real("clones","A8_LOCKED", global.locked_clones_A8);
// 9
global.locked_clones_A9 = ini_read_real("clones","A9_LOCKED", global.locked_clones_A9);
// 10
global.locked_clones_A10 = ini_read_real("clones","A10_LOCKED", global.locked_clones_A10);
// 11
global.locked_clones_A11 = ini_read_real("clones","A11_LOCKED", global.locked_clones_A11);
// 12
global.locked_clones_A12 = ini_read_real("clones","A12_LOCKED", global.locked_clones_A12);
// 13
global.locked_clones_A13 = ini_read_real("clones","A13_LOCKED", global.locked_clones_A13);
// 14
global.locked_clones_A14 = ini_read_real("clones","A14_LOCKED", global.locked_clones_A14);
// 15
global.locked_clones_A15 = ini_read_real("clones","A15_LOCKED", global.locked_clones_A15);
// 16
global.locked_clones_A16 = ini_read_real("clones","A16_LOCKED", global.locked_clones_A16);
// 17
global.locked_clones_A17 = ini_read_real("clones","A17_LOCKED", global.locked_clones_A17);
// 18
global.locked_clones_A18 = ini_read_real("clones","A18_LOCKED", global.locked_clones_A18);
// 19
global.locked_clones_A19 = ini_read_real("clones","A19_LOCKED", global.locked_clones_A19);
// 20
global.locked_clones_A20 = ini_read_real("clones","A20_LOCKED", global.locked_clones_A20);

        
        ini_close();
    }
}
