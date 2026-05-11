/// @description Insert description here
// You can write your code in this editor
nHitsphase= array_create(4)
nHitsphase[0]=1
nHitsphase[1]=10
nHitsphase[2]=15
nHitsphase[3]=25
nHits=0
myPhase = ReceiverStateBoss.Resting
window=false
gotHit=false
duration=50
drawRect=false
topduration = sprite_height - 8;
maxduration = topduration;



enum ReceiverStateBoss  {
Resting,
Phase1,
Phase2,
Phase3,
Filled,
	
}