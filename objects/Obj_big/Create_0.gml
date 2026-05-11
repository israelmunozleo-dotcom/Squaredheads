/// @description Insert description here
// You can write your code in this editor
/// CREATE EVENT

/// CREATE EVENT (Obj_big)
randomise()
// Each instance gets a unique random sprite and mask
StructureForm = array_create(6);
StructureMask = array_create(6);

StructureForm[0] = Spr_big_structure_1;
StructureForm[1] = Spr_big_structure_2;
StructureForm[2] = Spr_big_structure_3;
StructureForm[3] = Spr_big_structure_4;
StructureForm[4] = Spr_big_structure_5;
StructureForm[5] = Spr_big_structure_6;

StructureMask[0] = Spr_big_structure_mask_1;
StructureMask[1] = Spr_big_structure_mask_2;
StructureMask[2] = Spr_big_structure_mask_3;
StructureMask[3] = Spr_big_structure_mask_4;
StructureMask[4] = Spr_big_structure_mask_5;
StructureMask[5] = Spr_big_structure_mask_6

index = irandom(5);
// Assign new sprite and mask
image_index = index;  
sprite_index = StructureForm[index];  
//mask_index = StructureMask[index];

// Force a redraw to reflect changes immediately
image_alpha = 1
// Assign sprite and mask

myStructureState=BigStructureState.Peace