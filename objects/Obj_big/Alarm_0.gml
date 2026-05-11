/// @description Insert description here
// You can write your code in this editor

index = irandom(5);

// Assign new sprite and mask
image_index = index;  
sprite_index = StructureForm[index];  
//mask_index = StructureMask[index];

// Force a redraw to reflect changes immediately
image_alpha = 1; // Ensures visibility in case of transparency issues	
