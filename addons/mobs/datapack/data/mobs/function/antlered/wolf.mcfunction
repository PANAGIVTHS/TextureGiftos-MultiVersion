particle minecraft:spore_blossom_air ~ ~0.5 ~ 0.4 0.4 0.4 0 20
particle minecraft:block{block_state:"minecraft:moss_block"} ~ ~0.4 ~ 0.4 0.3 0.4 0.1 30
function mobs:hound/summon
tag @n[type=mannequin,tag=mobs.hound,distance=..1.5] add mobs.natural
