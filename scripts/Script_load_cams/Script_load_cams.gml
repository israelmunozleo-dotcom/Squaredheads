function Script_load_cams(){

    global.CamNumber = array_create(50,false);

    if (file_exists("cams.ini")) {
        ini_open("cams.ini");

        global.CamNumber[0]  = ini_read_real("cams","A0",global.CamNumber[0]);
        global.CamNumber[1]  = ini_read_real("cams","A1",global.CamNumber[1]);
        global.CamNumber[2]  = ini_read_real("cams","A2",global.CamNumber[2]);
        global.CamNumber[3]  = ini_read_real("cams","A3",global.CamNumber[3]);
        global.CamNumber[4]  = ini_read_real("cams","A4",global.CamNumber[4]);
        global.CamNumber[5]  = ini_read_real("cams","A5",global.CamNumber[5]);
        global.CamNumber[6]  = ini_read_real("cams","A6",global.CamNumber[6]);
        global.CamNumber[7]  = ini_read_real("cams","A7",global.CamNumber[7]);
        global.CamNumber[8]  = ini_read_real("cams","A8",global.CamNumber[8]);
        global.CamNumber[9]  = ini_read_real("cams","A9",global.CamNumber[9]);
        global.CamNumber[10] = ini_read_real("cams","A10",global.CamNumber[10]);
        global.CamNumber[11] = ini_read_real("cams","A11",global.CamNumber[11]);
        global.CamNumber[12] = ini_read_real("cams","A12",global.CamNumber[12]);
        global.CamNumber[13] = ini_read_real("cams","A13",global.CamNumber[13]);
        global.CamNumber[14] = ini_read_real("cams","A14",global.CamNumber[14]);
        global.CamNumber[15] = ini_read_real("cams","A15",global.CamNumber[15]);
        global.CamNumber[16] = ini_read_real("cams","A16",global.CamNumber[16]);
        global.CamNumber[17] = ini_read_real("cams","A17",global.CamNumber[17]);
        global.CamNumber[18] = ini_read_real("cams","A18",global.CamNumber[18]);
        global.CamNumber[19] = ini_read_real("cams","A19",global.CamNumber[19]);
        global.CamNumber[20] = ini_read_real("cams","A20",global.CamNumber[20]);
        global.CamNumber[21] = ini_read_real("cams","A21",global.CamNumber[21]);
        global.CamNumber[22] = ini_read_real("cams","A22",global.CamNumber[22]);
        global.CamNumber[23] = ini_read_real("cams","A23",global.CamNumber[23]);
        global.CamNumber[24] = ini_read_real("cams","A24",global.CamNumber[24]);
        global.CamNumber[25] = ini_read_real("cams","A25",global.CamNumber[25]);
        global.CamNumber[26] = ini_read_real("cams","A26",global.CamNumber[26]);
        global.CamNumber[27] = ini_read_real("cams","A27",global.CamNumber[27]);
        global.CamNumber[28] = ini_read_real("cams","A28",global.CamNumber[28]);
        global.CamNumber[29] = ini_read_real("cams","A29",global.CamNumber[29]);
        global.CamNumber[30] = ini_read_real("cams","A30",global.CamNumber[30]);
		global.CamNumber[30] = ini_read_real("cams","A30",global.CamNumber[30]);
		global.CamNumber[31] = ini_read_real("cams","A31",global.CamNumber[31]);
		global.CamNumber[32] = ini_read_real("cams","A32",global.CamNumber[32]);
		global.CamNumber[33] = ini_read_real("cams","A33",global.CamNumber[33]);
		global.CamNumber[34] = ini_read_real("cams","A34",global.CamNumber[34]);
		global.CamNumber[35] = ini_read_real("cams","A35",global.CamNumber[35]);
		global.CamNumber[36] = ini_read_real("cams","A36",global.CamNumber[36]);
		global.CamNumber[37] = ini_read_real("cams","A37",global.CamNumber[37]);
		global.CamNumber[38] = ini_read_real("cams","A38",global.CamNumber[38]);
		global.CamNumber[39] = ini_read_real("cams","A39",global.CamNumber[39]);
		global.CamNumber[40] = ini_read_real("cams","A40",global.CamNumber[40]);
		global.CamNumber[41] = ini_read_real("cams","A41",global.CamNumber[41]);
		global.CamNumber[42] = ini_read_real("cams","A42",global.CamNumber[42]);
		global.CamNumber[43] = ini_read_real("cams","A43",global.CamNumber[43]);
		global.CamNumber[44] = ini_read_real("cams","A44",global.CamNumber[44]);

        
        ini_close();
    }
}
