tag @s remove mobs.aloft
function mobs:more/body_back {body:$BROOD_HITBOX,walks:1.04}
function mobs:rig/quake {range:4,damage:$BROOD_PLUNGE}
playsound minecraft:item.mace.smash_ground_heavy hostile @a ~ ~ ~ 2 0.5
playsound minecraft:entity.spider.ambient hostile @a ~ ~ ~ 2 0.4
particle minecraft:block{block_state:"minecraft:coarse_dirt"} ~ ~0.1 ~ 2 0.1 2 0.1 150
particle minecraft:explosion ~ ~0.3 ~ 1 0.1 1 0 4
