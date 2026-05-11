function Script_load_ratings(){



    if (file_exists("ratings.ini")) {
        ini_open("ratings.ini");
///A1
global.rating_A1  = ini_read_real("ratings","A1",  global.rating_A1);
global.locked_keys_A1  = ini_read_real("ratings","A1_Key_lock",  global.locked_keys_A1);
global.locked_cameras_A1  = ini_read_real("ratings","A1_Cam_lock",  global.locked_cameras_A1);
global.locked_time_A1  = ini_read_real("ratings","A1_Time_lock",  global.locked_time_A1);
global.locked_clones_A1  = ini_read_real("ratings","A1_Clone_lock",  global.locked_clones_A1);

///A2
global.rating_A2  = ini_read_real("ratings","A2",  global.rating_A2);
global.locked_keys_A2  = ini_read_real("ratings","A2_Key_lock",  global.locked_keys_A2);
global.locked_cameras_A2  = ini_read_real("ratings","A2_Cam_lock",  global.locked_cameras_A2);
global.locked_time_A2  = ini_read_real("ratings","A2_Time_lock",  global.locked_time_A2);
global.locked_clones_A2  = ini_read_real("ratings","A2_Clone_lock",  global.locked_clones_A2);

///A3
global.rating_A3  = ini_read_real("ratings","A3",  global.rating_A3);
global.locked_keys_A3  = ini_read_real("ratings","A3_Key_lock",  global.locked_keys_A3);
global.locked_cameras_A3  = ini_read_real("ratings","A3_Cam_lock",  global.locked_cameras_A3);
global.locked_time_A3  = ini_read_real("ratings","A3_Time_lock",  global.locked_time_A3);
global.locked_clones_A3  = ini_read_real("ratings","A3_Clone_lock",  global.locked_clones_A3);

///A4
global.rating_A4  = ini_read_real("ratings","A4",  global.rating_A4);
global.locked_keys_A4  = ini_read_real("ratings","A4_Key_lock",  global.locked_keys_A4);
global.locked_cameras_A4  = ini_read_real("ratings","A4_Cam_lock",  global.locked_cameras_A4);
global.locked_time_A4  = ini_read_real("ratings","A4_Time_lock",  global.locked_time_A4);
global.locked_clones_A4  = ini_read_real("ratings","A4_Clone_lock",  global.locked_clones_A4);

///A5
global.rating_A5  = ini_read_real("ratings","A5",  global.rating_A5);
global.locked_keys_A5  = ini_read_real("ratings","A5_Key_lock",  global.locked_keys_A5);
global.locked_cameras_A5  = ini_read_real("ratings","A5_Cam_lock",  global.locked_cameras_A5);
global.locked_time_A5  = ini_read_real("ratings","A5_Time_lock",  global.locked_time_A5);
global.locked_clones_A5  = ini_read_real("ratings","A5_Clone_lock",  global.locked_clones_A5);

///A6
global.rating_A6  = ini_read_real("ratings","A6",  global.rating_A6);
global.locked_keys_A6  = ini_read_real("ratings","A6_Key_lock",  global.locked_keys_A6);
global.locked_cameras_A6  = ini_read_real("ratings","A6_Cam_lock",  global.locked_cameras_A6);
global.locked_time_A6  = ini_read_real("ratings","A6_Time_lock",  global.locked_time_A6);
global.locked_clones_A6  = ini_read_real("ratings","A6_Clone_lock",  global.locked_clones_A6);

///A7
global.rating_A7  = ini_read_real("ratings","A7",  global.rating_A7);
global.locked_keys_A7  = ini_read_real("ratings","A7_Key_lock",  global.locked_keys_A7);
global.locked_cameras_A7  = ini_read_real("ratings","A7_Cam_lock",  global.locked_cameras_A7);
global.locked_time_A7  = ini_read_real("ratings","A7_Time_lock",  global.locked_time_A7);
global.locked_clones_A7  = ini_read_real("ratings","A7_Clone_lock",  global.locked_clones_A7);

///A8
global.rating_A8  = ini_read_real("ratings","A8",  global.rating_A8);
global.locked_keys_A8  = ini_read_real("ratings","A8_Key_lock",  global.locked_keys_A8);
global.locked_cameras_A8  = ini_read_real("ratings","A8_Cam_lock",  global.locked_cameras_A8);
global.locked_time_A8  = ini_read_real("ratings","A8_Time_lock",  global.locked_time_A8);
global.locked_clones_A8  = ini_read_real("ratings","A8_Clone_lock",  global.locked_clones_A8);

///A9
global.rating_A9  = ini_read_real("ratings","A9",  global.rating_A9);
global.locked_keys_A9  = ini_read_real("ratings","A9_Key_lock",  global.locked_keys_A9);
global.locked_cameras_A9  = ini_read_real("ratings","A9_Cam_lock",  global.locked_cameras_A9);
global.locked_time_A9  = ini_read_real("ratings","A9_Time_lock",  global.locked_time_A9);
global.locked_clones_A9  = ini_read_real("ratings","A9_Clone_lock",  global.locked_clones_A9);

///A10
global.rating_A10  = ini_read_real("ratings","A10",  global.rating_A10);
global.locked_keys_A10  = ini_read_real("ratings","A10_Key_lock",  global.locked_keys_A10);
global.locked_cameras_A10  = ini_read_real("ratings","A10_Cam_lock",  global.locked_cameras_A10);
global.locked_time_A10  = ini_read_real("ratings","A10_Time_lock",  global.locked_time_A10);
global.locked_clones_A10  = ini_read_real("ratings","A10_Clone_lock",  global.locked_clones_A10);

///A11
global.rating_A11  = ini_read_real("ratings","A11",  global.rating_A11);
global.locked_keys_A11  = ini_read_real("ratings","A11_Key_lock",  global.locked_keys_A11);
global.locked_cameras_A11  = ini_read_real("ratings","A11_Cam_lock",  global.locked_cameras_A11);
global.locked_time_A11  = ini_read_real("ratings","A11_Time_lock",  global.locked_time_A11);
global.locked_clones_A11  = ini_read_real("ratings","A11_Clone_lock",  global.locked_clones_A11);

///A12
global.rating_A12  = ini_read_real("ratings","A12",  global.rating_A12);
global.locked_keys_A12  = ini_read_real("ratings","A12_Key_lock",  global.locked_keys_A12);
global.locked_cameras_A12  = ini_read_real("ratings","A12_Cam_lock",  global.locked_cameras_A12);
global.locked_time_A12  = ini_read_real("ratings","A12_Time_lock",  global.locked_time_A12);
global.locked_clones_A12  = ini_read_real("ratings","A12_Clone_lock",  global.locked_clones_A12);

///A13
global.rating_A13  = ini_read_real("ratings","A13",  global.rating_A13);
global.locked_keys_A13  = ini_read_real("ratings","A13_Key_lock",  global.locked_keys_A13);
global.locked_cameras_A13  = ini_read_real("ratings","A13_Cam_lock",  global.locked_cameras_A13);
global.locked_time_A13  = ini_read_real("ratings","A13_Time_lock",  global.locked_time_A13);
global.locked_clones_A13  = ini_read_real("ratings","A13_Clone_lock",  global.locked_clones_A13);

///A14
global.rating_A14  = ini_read_real("ratings","A14",  global.rating_A14);
global.locked_keys_A14  = ini_read_real("ratings","A14_Key_lock",  global.locked_keys_A14);
global.locked_cameras_A14  = ini_read_real("ratings","A14_Cam_lock",  global.locked_cameras_A14);
global.locked_time_A14  = ini_read_real("ratings","A14_Time_lock",  global.locked_time_A14);
global.locked_clones_A14  = ini_read_real("ratings","A14_Clone_lock",  global.locked_clones_A14);

///A15
global.rating_A15  = ini_read_real("ratings","A15",  global.rating_A15);
global.locked_keys_A15  = ini_read_real("ratings","A15_Key_lock",  global.locked_keys_A15);
global.locked_cameras_A15  = ini_read_real("ratings","A15_Cam_lock",  global.locked_cameras_A15);
global.locked_time_A15  = ini_read_real("ratings","A15_Time_lock",  global.locked_time_A15);
global.locked_clones_A15  = ini_read_real("ratings","A15_Clone_lock",  global.locked_clones_A15);

///A16
global.rating_A16  = ini_read_real("ratings","A16",  global.rating_A16);
global.locked_keys_A16  = ini_read_real("ratings","A16_Key_lock",  global.locked_keys_A16);
global.locked_cameras_A16  = ini_read_real("ratings","A16_Cam_lock",  global.locked_cameras_A16);
global.locked_time_A16  = ini_read_real("ratings","A16_Time_lock",  global.locked_time_A16);
global.locked_clones_A16  = ini_read_real("ratings","A16_Clone_lock",  global.locked_clones_A16);

///A17
global.rating_A17  = ini_read_real("ratings","A17",  global.rating_A17);
global.locked_keys_A17  = ini_read_real("ratings","A17_Key_lock",  global.locked_keys_A17);
global.locked_cameras_A17  = ini_read_real("ratings","A17_Cam_lock",  global.locked_cameras_A17);
global.locked_time_A17  = ini_read_real("ratings","A17_Time_lock",  global.locked_time_A17);
global.locked_clones_A17  = ini_read_real("ratings","A17_Clone_lock",  global.locked_clones_A17);

///A18
global.rating_A18  = ini_read_real("ratings","A18",  global.rating_A18);
global.locked_keys_A18  = ini_read_real("ratings","A18_Key_lock",  global.locked_keys_A18);
global.locked_cameras_A18  = ini_read_real("ratings","A18_Cam_lock",  global.locked_cameras_A18);
global.locked_time_A18  = ini_read_real("ratings","A18_Time_lock",  global.locked_time_A18);
global.locked_clones_A18  = ini_read_real("ratings","A18_Clone_lock",  global.locked_clones_A18);

///A19
global.rating_A19  = ini_read_real("ratings","A19",  global.rating_A19);
global.locked_keys_A19  = ini_read_real("ratings","A19_Key_lock",  global.locked_keys_A19);
global.locked_cameras_A19  = ini_read_real("ratings","A19_Cam_lock",  global.locked_cameras_A19);
global.locked_time_A19  = ini_read_real("ratings","A19_Time_lock",  global.locked_time_A19);
global.locked_clones_A19  = ini_read_real("ratings","A19_Clone_lock",  global.locked_clones_A19);

///A20
global.rating_A20  = ini_read_real("ratings","A20",  global.rating_A20);
global.locked_keys_A20  = ini_read_real("ratings","A20_Key_lock",  global.locked_keys_A20);
global.locked_cameras_A20  = ini_read_real("ratings","A20_Cam_lock",  global.locked_cameras_A20);
global.locked_time_A20  = ini_read_real("ratings","A20_Time_lock",  global.locked_time_A20);
global.locked_clones_A20  = ini_read_real("ratings","A20_Clone_lock",  global.locked_clones_A20);

        ini_close();
    }
}
