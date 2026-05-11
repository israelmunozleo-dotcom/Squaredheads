function Script_load_times(){



    if (file_exists("times.ini")) {
        ini_open("times.ini");

global.last_time_A1  = ini_read_real("times","A1",  global.last_time_A1);
global.last_time_A2  = ini_read_real("times","A2",  global.last_time_A2);
global.last_time_A3  = ini_read_real("times","A3",  global.last_time_A3);
global.last_time_A4  = ini_read_real("times","A4",  global.last_time_A4);
global.last_time_A5  = ini_read_real("times","A5",  global.last_time_A5);
global.last_time_A6  = ini_read_real("times","A6",  global.last_time_A6);
global.last_time_A7  = ini_read_real("times","A7",  global.last_time_A7);
global.last_time_A8  = ini_read_real("times","A8",  global.last_time_A8);
global.last_time_A9  = ini_read_real("times","A9",  global.last_time_A9);
global.last_time_A10 = ini_read_real("times","A10", global.last_time_A10);
global.last_time_A11 = ini_read_real("times","A11", global.last_time_A11);
global.last_time_A12 = ini_read_real("times","A12", global.last_time_A12);
global.last_time_A13 = ini_read_real("times","A13", global.last_time_A13);
global.last_time_A14 = ini_read_real("times","A14", global.last_time_A14);
global.last_time_A15 = ini_read_real("times","A15", global.last_time_A15);
global.last_time_A16 = ini_read_real("times","A16", global.last_time_A16);
global.last_time_A17 = ini_read_real("times","A17", global.last_time_A17);
global.last_time_A18 = ini_read_real("times","A18", global.last_time_A18);
global.last_time_A19 = ini_read_real("times","A19", global.last_time_A19);
global.last_time_A20 = ini_read_real("times","A20", global.last_time_A20);


        
        ini_close();
    }
}
