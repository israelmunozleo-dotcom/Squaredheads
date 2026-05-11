// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_save_ratings(){
	
	switch room{
		
		// 1
case Rm_A1:
	///A1
				if (global.KeyNumber[0] && global.KeyNumber[1]) && global.locked_keys_A1=false{

				global.rating_A1+=1
					global.locked_keys_A1=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A1",global.rating_A1);
						 ini_write_real("ratings","A1_Key_lock",global.locked_keys_A1);
	   
				    ini_close();


				}
				if (global.CamNumber[0] && global.CamNumber[1] )&& !global.locked_cameras_A1{

				global.rating_A1+=1
					global.locked_cameras_A1=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A1",global.rating_A1);
					 ini_write_real("ratings","A1_Cam_lock",global.locked_cameras_A1);
				    ini_close();


				}
				
				if (global.total_clones_A1 == global.max_clones_A1) && !global.locked_clones_A1 {
 
					global.locked_clones_A1=true
						global.rating_A1+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A1",global.rating_A1);
								ini_write_real("ratings","A1_Clone_lock",global.locked_clones_A1);
								ini_close();
				}

					if (global.last_time_A1<global.time_to_beat_A1) && !global.locked_time_A1{
						 global.locked_time_A1=true
						 global.rating_A1+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A1",global.rating_A1);
									ini_write_real("ratings","A1_Time_lock",global.locked_time_A1);
									ini_close();
									show_message(string("saved"))
					}

				

break;

// 2
case Rm_A2:
	///A2
				if (global.KeyNumber[2]) && global.locked_keys_A2=false{

				global.rating_A2+=1
					global.locked_keys_A2=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A2",global.rating_A2);
						 ini_write_real("ratings","A2_Key_lock",global.locked_keys_A2);
	   
				    ini_close();


				}
				if (global.CamNumber[2] )&& !global.locked_cameras_A2{

				global.rating_A2+=1
					global.locked_cameras_A2=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A2",global.rating_A2);
					 ini_write_real("ratings","A2_Cam_lock",global.locked_cameras_A2);
				    ini_close();


				}
				
				if (global.total_clones_A2 == global.max_clones_A2) && !global.locked_clones_A2 {
 
					global.locked_clones_A2=true
						global.rating_A2+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A2",global.rating_A2);
								ini_write_real("ratings","A2_Clone_lock",global.locked_clones_A2);
								ini_close();
				}

					if (global.last_time_A2<global.time_to_beat_A2) && !global.locked_time_A2{
						 global.locked_time_A2=true
						 global.rating_A2+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A2",global.rating_A2);
									ini_write_real("ratings","A2_Time_lock",global.locked_time_A2);
									ini_close();
					}

				

break;

// 3
case Rm_A3:
	///A3
				if (global.KeyNumber[3] ) && global.locked_keys_A3=false{

				global.rating_A3+=1
					global.locked_keys_A3=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A3",global.rating_A3);
						 ini_write_real("ratings","A3_Key_lock",global.locked_keys_A3);
	   
				    ini_close();


				}
				if (global.CamNumber[3]  )&& !global.locked_cameras_A3{

				global.rating_A3+=1
					global.locked_cameras_A3=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A3",global.rating_A3);
					 ini_write_real("ratings","A3_Cam_lock",global.locked_cameras_A3);
				    ini_close();


				}
				
				if (global.total_clones_A3 == global.max_clones_A3) && !global.locked_clones_A3 {
 
					global.locked_clones_A3=true
						global.rating_A3+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A3",global.rating_A3);
								ini_write_real("ratings","A3_Clone_lock",global.locked_clones_A3);
								ini_close();
				}

					if (global.last_time_A3<global.time_to_beat_A3) && !global.locked_time_A3{
						 global.locked_time_A3=true
						 global.rating_A3+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A3",global.rating_A3);
									ini_write_real("ratings","A3_Time_lock",global.locked_time_A3);
									ini_close();
					}

				

break;

// 4
case Rm_A4:
	///A4
				if (global.KeyNumber[4]) && global.locked_keys_A4=false{

				global.rating_A4+=1
					global.locked_keys_A4=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A4",global.rating_A4);
						 ini_write_real("ratings","A4_Key_lock",global.locked_keys_A4);
	   
				    ini_close();


				}
				if (global.CamNumber[4]  )&& !global.locked_cameras_A4{

				global.rating_A4+=1
					global.locked_cameras_A4=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A4",global.rating_A4);
					 ini_write_real("ratings","A4_Cam_lock",global.locked_cameras_A4);
				    ini_close();


				}
				
				if (global.total_clones_A4 == global.max_clones_A4) && !global.locked_clones_A4 {
 
					global.locked_clones_A4=true
						global.rating_A4+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A4",global.rating_A4);
								ini_write_real("ratings","A4_Clone_lock",global.locked_clones_A4);
								ini_close();
				}

					if (global.last_time_A4<global.time_to_beat_A4) && !global.locked_time_A4{
						 global.locked_time_A4=true
						 global.rating_A4+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A4",global.rating_A4);
									ini_write_real("ratings","A4_Time_lock",global.locked_time_A4);
									ini_close();
					}

				

break;

// 5
case Rm_A5:
	///A5
				if (global.KeyNumber[5] && global.KeyNumber[6]) && global.locked_keys_A5=false{

				global.rating_A5+=1
					global.locked_keys_A5=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A5",global.rating_A5);
						 ini_write_real("ratings","A5_Key_lock",global.locked_keys_A5);
	   
				    ini_close();


				}
				if (global.CamNumber[5] && global.CamNumber[6] && global.CamNumber[7] )&& !global.locked_cameras_A5{

				global.rating_A5+=1
					global.locked_cameras_A5=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A5",global.rating_A5);
					 ini_write_real("ratings","A5_Cam_lock",global.locked_cameras_A5);
				    ini_close();


				}
				
				if (global.total_clones_A5 == global.max_clones_A5) && !global.locked_clones_A5 {
 
					global.locked_clones_A5=true
						global.rating_A5+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A5",global.rating_A5);
								ini_write_real("ratings","A5_Clone_lock",global.locked_clones_A5);
								ini_close();
				}

					if (global.last_time_A5<global.time_to_beat_A5) && !global.locked_time_A5{
						 global.locked_time_A5=true
						 global.rating_A5+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A5",global.rating_A5);
									ini_write_real("ratings","A5_Time_lock",global.locked_time_A5);
									ini_close();
					}

				

break;

// 6
case Rm_A6:
	///A6
				if (global.KeyNumber[7]) && global.locked_keys_A6=false{

				global.rating_A6+=1
					global.locked_keys_A6=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A6",global.rating_A6);
						 ini_write_real("ratings","A6_Key_lock",global.locked_keys_A6);
	   
				    ini_close();


				}
				if (global.CamNumber[8] && global.CamNumber[9] )&& !global.locked_cameras_A6{

				global.rating_A6+=1
					global.locked_cameras_A6=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A6",global.rating_A6);
					 ini_write_real("ratings","A6_Cam_lock",global.locked_cameras_A6);
				    ini_close();


				}
				
				if (global.total_clones_A6 == global.max_clones_A6) && !global.locked_clones_A6 {
 
					global.locked_clones_A6=true
						global.rating_A6+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A6",global.rating_A6);
								ini_write_real("ratings","A6_Clone_lock",global.locked_clones_A6);
								ini_close();
				}

					if (global.last_time_A6<global.time_to_beat_A6) && !global.locked_time_A6{
						 global.locked_time_A6=true
						 global.rating_A6+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A6",global.rating_A6);
									ini_write_real("ratings","A6_Time_lock",global.locked_time_A6);
									ini_close();
					}

				

break;

// 7
case Rm_A7:
	///A7
				if (global.KeyNumber[8] ) && global.locked_keys_A7=false{

				global.rating_A7+=1
					global.locked_keys_A7=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A7",global.rating_A7);
						 ini_write_real("ratings","A7_Key_lock",global.locked_keys_A7);
	   
				    ini_close();


				}
				if (global.CamNumber[10] && global.CamNumber[11] )&& !global.locked_cameras_A7{

				global.rating_A7+=1
					global.locked_cameras_A7=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A7",global.rating_A7);
					 ini_write_real("ratings","A7_Cam_lock",global.locked_cameras_A7);
				    ini_close();


				}
				
				if (global.total_clones_A7 == global.max_clones_A7) && !global.locked_clones_A7 {
 
					global.locked_clones_A7=true
						global.rating_A7+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A7",global.rating_A7);
								ini_write_real("ratings","A7_Clone_lock",global.locked_clones_A7);
								ini_close();
				}

					if (global.last_time_A7<global.time_to_beat_A7) && !global.locked_time_A7{
						 global.locked_time_A7=true
						 global.rating_A7+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A7",global.rating_A7);
									ini_write_real("ratings","A7_Time_lock",global.locked_time_A7);
									ini_close();
					}

				

break;

// 8
case Rm_A8:
	///A8
				if (global.KeyNumber[9] ) && global.locked_keys_A8=false{

				global.rating_A8+=1
					global.locked_keys_A8=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A8",global.rating_A8);
						 ini_write_real("ratings","A8_Key_lock",global.locked_keys_A8);
	   
				    ini_close();


				}
				if (global.CamNumber[12] && global.CamNumber[13] )&& !global.locked_cameras_A8{

				global.rating_A8+=1
					global.locked_cameras_A8=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A8",global.rating_A8);
					 ini_write_real("ratings","A8_Cam_lock",global.locked_cameras_A8);
				    ini_close();


				}
				
				if (global.total_clones_A8 == global.max_clones_A8) && !global.locked_clones_A8 {
 
					global.locked_clones_A8=true
						global.rating_A8+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A8",global.rating_A8);
								ini_write_real("ratings","A8_Clone_lock",global.locked_clones_A8);
								ini_close();
				}

					if (global.last_time_A8<global.time_to_beat_A8) && !global.locked_time_A8{
						 global.locked_time_A8=true
						 global.rating_A8+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A8",global.rating_A8);
									ini_write_real("ratings","A8_Time_lock",global.locked_time_A8);
									ini_close();
					}

				

break;

// 9
case Rm_A9:
	///A9
				if (global.KeyNumber[10]) && global.locked_keys_A9=false{

				global.rating_A9+=1
					global.locked_keys_A9=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A9",global.rating_A9);
						 ini_write_real("ratings","A9_Key_lock",global.locked_keys_A9);
	   
				    ini_close();


				}
				if (global.CamNumber[14] && global.CamNumber[15] )&& !global.locked_cameras_A9{

				global.rating_A9+=1
					global.locked_cameras_A9=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A9",global.rating_A9);
					 ini_write_real("ratings","A9_Cam_lock",global.locked_cameras_A9);
				    ini_close();


				}
				
				if (global.total_clones_A9 == global.max_clones_A9) && !global.locked_clones_A9 {
 
					global.locked_clones_A9=true
						global.rating_A9+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A9",global.rating_A9);
								ini_write_real("ratings","A9_Clone_lock",global.locked_clones_A9);
								ini_close();
				}

					if (global.last_time_A9<global.time_to_beat_A9) && !global.locked_time_A9{
						 global.locked_time_A9=true
						 global.rating_A9+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A9",global.rating_A9);
									ini_write_real("ratings","A9_Time_lock",global.locked_time_A9);
									ini_close();
					}

				

break;

// 10
case Rm_A10:
	///A10
				if (global.KeyNumber[11] && global.KeyNumber[12]) && global.locked_keys_A10=false{

				global.rating_A10+=1
					global.locked_keys_A10=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A10",global.rating_A10);
						 ini_write_real("ratings","A10_Key_lock",global.locked_keys_A10);
	   
				    ini_close();


				}
				if (global.CamNumber[16] && global.CamNumber[17] )&& !global.locked_cameras_A10{

				global.rating_A10+=1
					global.locked_cameras_A10=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A10",global.rating_A10);
					 ini_write_real("ratings","A10_Cam_lock",global.locked_cameras_A10);
				    ini_close();


				}
				
				if (global.total_clones_A10 == global.max_clones_A10) && !global.locked_clones_A10 {
 
					global.locked_clones_A10=true
						global.rating_A10+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A10",global.rating_A10);
								ini_write_real("ratings","A10_Clone_lock",global.locked_clones_A10);
								ini_close();
				}

					if (global.last_time_A10<global.time_to_beat_A10) && !global.locked_time_A10{
						 global.locked_time_A10=true
						 global.rating_A10+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A10",global.rating_A10);
									ini_write_real("ratings","A10_Time_lock",global.locked_time_A10);
									ini_close();
					}

				

break;

// 11
case Rm_A11:
	///A11
				if (global.KeyNumber[13] && global.KeyNumber[14]) && global.locked_keys_A11=false{

				global.rating_A11+=1
					global.locked_keys_A11=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A11",global.rating_A11);
						 ini_write_real("ratings","A11_Key_lock",global.locked_keys_A11);
	   
				    ini_close();


				}
				if (global.CamNumber[18] && global.CamNumber[19] )&& !global.locked_cameras_A11{

				global.rating_A11+=1
					global.locked_cameras_A11=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A11",global.rating_A11);
					 ini_write_real("ratings","A11_Cam_lock",global.locked_cameras_A11);
				    ini_close();


				}
				
				if (global.total_clones_A11 == global.max_clones_A11) && !global.locked_clones_A11 {
 
					global.locked_clones_A11=true
						global.rating_A11+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A11",global.rating_A11);
								ini_write_real("ratings","A11_Clone_lock",global.locked_clones_A11);
								ini_close();
				}

					if (global.last_time_A11<global.time_to_beat_A11) && !global.locked_time_A11{
						 global.locked_time_A11=true
						 global.rating_A11+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A11",global.rating_A11);
									ini_write_real("ratings","A11_Time_lock",global.locked_time_A11);
									ini_close();
					}

				

break;

// 12
case Rm_A12:
	///A12
				if (global.KeyNumber[15] ) && global.locked_keys_A12=false{

				global.rating_A12+=1
					global.locked_keys_A12=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A12",global.rating_A12);
						 ini_write_real("ratings","A12_Key_lock",global.locked_keys_A12);
	   
				    ini_close();


				}
				if (global.CamNumber[20] && global.CamNumber[21] )&& !global.locked_cameras_A12{

				global.rating_A12+=1
					global.locked_cameras_A12=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A12",global.rating_A12);
					 ini_write_real("ratings","A12_Cam_lock",global.locked_cameras_A12);
				    ini_close();


				}
				
				if (global.total_clones_A12 == global.max_clones_A12) && !global.locked_clones_A12 {
 
					global.locked_clones_A12=true
						global.rating_A12+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A12",global.rating_A12);
								ini_write_real("ratings","A12_Clone_lock",global.locked_clones_A12);
								ini_close();
				}

					if (global.last_time_A12<global.time_to_beat_A12) && !global.locked_time_A12{
						 global.locked_time_A12=true
						 global.rating_A12+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A12",global.rating_A12);
									ini_write_real("ratings","A12_Time_lock",global.locked_time_A12);
									ini_close();
					}

				

break;

// 13
case Rm_A13:
	///A13
				if (global.KeyNumber[16] && global.KeyNumber[17]) && global.locked_keys_A13=false{

				global.rating_A13+=1
					global.locked_keys_A13=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A13",global.rating_A13);
						 ini_write_real("ratings","A13_Key_lock",global.locked_keys_A13);
	   
				    ini_close();


				}
				if (global.CamNumber[22] && global.CamNumber[23] && global.CamNumber[24] )&& !global.locked_cameras_A13{

				global.rating_A13+=1
					global.locked_cameras_A13=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A13",global.rating_A13);
					 ini_write_real("ratings","A13_Cam_lock",global.locked_cameras_A13);
				    ini_close();


				}
				
				if (global.total_clones_A13 == global.max_clones_A13) && !global.locked_clones_A13 {
 
					global.locked_clones_A13=true
						global.rating_A13+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A13",global.rating_A13);
								ini_write_real("ratings","A13_Clone_lock",global.locked_clones_A13);
								ini_close();
				}

					if (global.last_time_A13<global.time_to_beat_A13) && !global.locked_time_A13{
						 global.locked_time_A13=true
						 global.rating_A13+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A13",global.rating_A13);
									ini_write_real("ratings","A13_Time_lock",global.locked_time_A13);
									ini_close();
					}

				

break;

// 14
case Rm_A14:
	///A14
				if (global.KeyNumber[18] && global.KeyNumber[19]) && global.locked_keys_A14=false{

				global.rating_A14+=1
					global.locked_keys_A14=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A14",global.rating_A14);
						 ini_write_real("ratings","A14_Key_lock",global.locked_keys_A14);
	   
				    ini_close();


				}
				if (global.CamNumber[25] && global.CamNumber[26] )&& !global.locked_cameras_A14{

				global.rating_A14+=1
					global.locked_cameras_A14=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A14",global.rating_A14);
					 ini_write_real("ratings","A14_Cam_lock",global.locked_cameras_A14);
				    ini_close();


				}
				
				if (global.total_clones_A14 == global.max_clones_A14) && !global.locked_clones_A14 {
 
					global.locked_clones_A14=true
						global.rating_A14+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A14",global.rating_A14);
								ini_write_real("ratings","A14_Clone_lock",global.locked_clones_A14);
								ini_close();
				}

					if (global.last_time_A14<global.time_to_beat_A14) && !global.locked_time_A14{
						 global.locked_time_A14=true
						 global.rating_A14+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A14",global.rating_A14);
									ini_write_real("ratings","A14_Time_lock",global.locked_time_A14);
									ini_close();
					}

				

break;

// 15
case Rm_A15:
	///A15
				if (global.KeyNumber[20] && global.KeyNumber[21]) && global.locked_keys_A15=false{

				global.rating_A15+=1
					global.locked_keys_A15=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A15",global.rating_A15);
						 ini_write_real("ratings","A15_Key_lock",global.locked_keys_A15);
	   
				    ini_close();


				}
				if (global.CamNumber[27] && global.CamNumber[28] )&& !global.locked_cameras_A15{

				global.rating_A15+=1
					global.locked_cameras_A15=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A15",global.rating_A15);
					 ini_write_real("ratings","A15_Cam_lock",global.locked_cameras_A15);
				    ini_close();


				}
				
				if (global.total_clones_A15 == global.max_clones_A15) && !global.locked_clones_A15 {
 
					global.locked_clones_A15=true
						global.rating_A15+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A15",global.rating_A15);
								ini_write_real("ratings","A15_Clone_lock",global.locked_clones_A15);
								ini_close();
				}

					if (global.last_time_A15<global.time_to_beat_A15) && !global.locked_time_A15{
						 global.locked_time_A15=true
						 global.rating_A15+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A15",global.rating_A15);
									ini_write_real("ratings","A15_Time_lock",global.locked_time_A15);
									ini_close();
					}

				

break;

// 16
case Rm_A16:
	///A16
				if (global.KeyNumber[22]) && global.locked_keys_A16=false{

				global.rating_A16+=1
					global.locked_keys_A16=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A16",global.rating_A16);
						 ini_write_real("ratings","A16_Key_lock",global.locked_keys_A16);
	   
				    ini_close();


				}
				if (global.CamNumber[29] && global.CamNumber[30]&& global.CamNumber[31]&& global.CamNumber[32] )&& !global.locked_cameras_A16{

				global.rating_A16+=1
					global.locked_cameras_A16=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A16",global.rating_A16);
					 ini_write_real("ratings","A16_Cam_lock",global.locked_cameras_A16);
				    ini_close();


				}
				
				if (global.total_clones_A16 == global.max_clones_A16) && !global.locked_clones_A16 {
 
					global.locked_clones_A16=true
						global.rating_A16+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A16",global.rating_A16);
								ini_write_real("ratings","A16_Clone_lock",global.locked_clones_A16);
								ini_close();
				}

					if (global.last_time_A16<global.time_to_beat_A16) && !global.locked_time_A16{
						 global.locked_time_A16=true
						 global.rating_A16+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A16",global.rating_A16);
									ini_write_real("ratings","A16_Time_lock",global.locked_time_A16);
									ini_close();
					}

				

break;

// 17
case Rm_A17:
	///A17
				if (global.KeyNumber[23] && global.KeyNumber[24]) && global.locked_keys_A17=false{

				global.rating_A17+=1
					global.locked_keys_A17=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A17",global.rating_A17);
						 ini_write_real("ratings","A17_Key_lock",global.locked_keys_A17);
	   
				    ini_close();


				}
				if (global.CamNumber[33] && global.CamNumber[34] && global.CamNumber[35] )&& !global.locked_cameras_A17{

				global.rating_A17+=1
					global.locked_cameras_A17=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A17",global.rating_A17);
					 ini_write_real("ratings","A17_Cam_lock",global.locked_cameras_A17);
				    ini_close();


				}
				
				if (global.total_clones_A17 == global.max_clones_A17) && !global.locked_clones_A17 {
 
					global.locked_clones_A17=true
						global.rating_A17+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A17",global.rating_A17);
								ini_write_real("ratings","A17_Clone_lock",global.locked_clones_A17);
								ini_close();
				}

					if (global.last_time_A17<global.time_to_beat_A17) && !global.locked_time_A17{
						 global.locked_time_A17=true
						 global.rating_A17+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A17",global.rating_A17);
									ini_write_real("ratings","A17_Time_lock",global.locked_time_A17);
									ini_close();
					}

				

break;

// 18
case Rm_A18:
	///A18
				if (global.KeyNumber[25]) && global.locked_keys_A18=false{

				global.rating_A18+=1
					global.locked_keys_A18=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A18",global.rating_A18);
						 ini_write_real("ratings","A18_Key_lock",global.locked_keys_A18);
	   
				    ini_close();


				}
				if (global.CamNumber[36] && global.CamNumber[37] )&& !global.locked_cameras_A18{

				global.rating_A18+=1
					global.locked_cameras_A18=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A18",global.rating_A18);
					 ini_write_real("ratings","A18_Cam_lock",global.locked_cameras_A18);
				    ini_close();


				}
				
				if (global.total_clones_A18 == global.max_clones_A18) && !global.locked_clones_A18 {
 
					global.locked_clones_A18=true
						global.rating_A18+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A18",global.rating_A18);
								ini_write_real("ratings","A18_Clone_lock",global.locked_clones_A18);
								ini_close();
				}

					if (global.last_time_A18<global.time_to_beat_A18) && !global.locked_time_A18{
						 global.locked_time_A18=true
						 global.rating_A18+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A18",global.rating_A18);
									ini_write_real("ratings","A18_Time_lock",global.locked_time_A18);
									ini_close();
					}

				

break;

// 19
case Rm_A19:
	///A19
				if (global.KeyNumber[26] ) && global.locked_keys_A19=false{

				global.rating_A19+=1
					global.locked_keys_A19=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A19",global.rating_A19);
						 ini_write_real("ratings","A19_Key_lock",global.locked_keys_A19);
	   
				    ini_close();


				}
				if (global.CamNumber[38] && global.CamNumber[39] && global.CamNumber[40] )&& !global.locked_cameras_A19{

				global.rating_A19+=1
					global.locked_cameras_A19=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A19",global.rating_A19);
					 ini_write_real("ratings","A19_Cam_lock",global.locked_cameras_A19);
				    ini_close();


				}
				
				if (global.total_clones_A19 == global.max_clones_A19) && !global.locked_clones_A19 {
 
					global.locked_clones_A19=true
						global.rating_A19+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A19",global.rating_A19);
								ini_write_real("ratings","A19_Clone_lock",global.locked_clones_A19);
								ini_close();
				}

					if (global.last_time_A19<global.time_to_beat_A19) && !global.locked_time_A19{
						 global.locked_time_A19=true
						 global.rating_A19+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A19",global.rating_A19);
									ini_write_real("ratings","A19_Time_lock",global.locked_time_A19);
									ini_close();
					}

				

break;

// 20
case Rm_A20:
	///A20
				if (global.KeyNumber[27] ) && global.locked_keys_A20=false{

				global.rating_A20+=1
					global.locked_keys_A20=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A20",global.rating_A20);
						 ini_write_real("ratings","A20_Key_lock",global.locked_keys_A20);
	   
				    ini_close();


				}
				if (global.CamNumber[41] && global.CamNumber[42] && global.CamNumber[43] && global.CamNumber[44] )&& !global.locked_cameras_A20{

				global.rating_A20+=1
					global.locked_cameras_A20=true
				  ini_open("ratings.ini");
				    ini_write_real("ratings","A20",global.rating_A20);
					 ini_write_real("ratings","A20_Cam_lock",global.locked_cameras_A20);
				    ini_close();


				}
				
				if (global.total_clones_A20 == global.max_clones_A20) && !global.locked_clones_A20 {
 
					global.locked_clones_A20=true
						global.rating_A20+=1
					ini_open("ratings.ini");
								ini_write_real("ratings","A20",global.rating_A20);
								ini_write_real("ratings","A20_Clone_lock",global.locked_clones_A20);
								ini_close();
				}

					if (global.last_time_A20<global.time_to_beat_A20) && !global.locked_time_A20{
						 global.locked_time_A20=true
						 global.rating_A20+=1
						 ini_open("ratings.ini");
									ini_write_real("ratings","A20",global.rating_A20);
									ini_write_real("ratings","A20_Time_lock",global.locked_time_A20);
									ini_close();
					}

				

break;

	}

}