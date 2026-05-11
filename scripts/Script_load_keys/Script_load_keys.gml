// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_load_keys(){

global.KeyNumber = array_create(28,false);
if (file_exists("keys.ini")) {
    ini_open("keys.ini");
	///ASSIGNED
global.KeyNumber[0]  = ini_read_real("keys","A0",global.KeyNumber[0]);///A_1
global.KeyNumber[1]  = ini_read_real("keys","A1",global.KeyNumber[1]);///A_1
global.KeyNumber[2]  = ini_read_real("keys","A2",global.KeyNumber[2]);///A_2
global.KeyNumber[3]  = ini_read_real("keys","A3",global.KeyNumber[3]);///A_3
global.KeyNumber[4]  = ini_read_real("keys","A4",global.KeyNumber[4]);///A_4
global.KeyNumber[5]  = ini_read_real("keys","A5",global.KeyNumber[5]);///A_5
global.KeyNumber[6]  = ini_read_real("keys","A6",global.KeyNumber[6]);///A_5
global.KeyNumber[7]  = ini_read_real("keys","A7",global.KeyNumber[7]);///A_6
global.KeyNumber[8]  = ini_read_real("keys","A8",global.KeyNumber[8]);///A_7
global.KeyNumber[9]  = ini_read_real("keys","A9",global.KeyNumber[9]);///A_8
global.KeyNumber[10]  = ini_read_real("keys","A10",global.KeyNumber[10]);///A_9
global.KeyNumber[11]  = ini_read_real("keys","A11",global.KeyNumber[11]);///A_10
global.KeyNumber[12]  = ini_read_real("keys","A12",global.KeyNumber[12]);///A_10
global.KeyNumber[13]  = ini_read_real("keys","A13",global.KeyNumber[13]);///A_11
global.KeyNumber[14]  = ini_read_real("keys","A14",global.KeyNumber[14]);///A_11
global.KeyNumber[15]  = ini_read_real("keys","A15",global.KeyNumber[15]);///A_12
global.KeyNumber[16]  = ini_read_real("keys","A16",global.KeyNumber[16]);///A_13
global.KeyNumber[17]  = ini_read_real("keys","A17",global.KeyNumber[17]);///A_13
global.KeyNumber[18]  = ini_read_real("keys","A18",global.KeyNumber[18]);///A_14
global.KeyNumber[19]  = ini_read_real("keys","A19",global.KeyNumber[19]);///A_14
global.KeyNumber[20]  = ini_read_real("keys","A20",global.KeyNumber[20]);///A_15
global.KeyNumber[21]  = ini_read_real("keys","A21",global.KeyNumber[21]);///A_15
global.KeyNumber[22]  = ini_read_real("keys","A22",global.KeyNumber[22]);///A_16
global.KeyNumber[23]  = ini_read_real("keys","A23",global.KeyNumber[23]);///A_17
global.KeyNumber[24]  = ini_read_real("keys","A24",global.KeyNumber[24]);///A_17
global.KeyNumber[25]  = ini_read_real("keys","A25",global.KeyNumber[25]);///A_18
global.KeyNumber[26]  = ini_read_real("keys","A26",global.KeyNumber[26]);///A_19
global.KeyNumber[27]  = ini_read_real("keys","A27",global.KeyNumber[27]);///A_20
///UNASSIGNED

    ini_close();

}
}