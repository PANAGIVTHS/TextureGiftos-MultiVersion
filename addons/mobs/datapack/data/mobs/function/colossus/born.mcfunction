bossbar add mobs:colossus {text:"The Bone Colossus",color:"light_purple"}
bossbar set mobs:colossus color purple
bossbar set mobs:colossus style notched_10
bossbar set mobs:colossus max $COLOSSUS_HEALTH
tag @s add mobs.boss
function mobs:colossus/heap
