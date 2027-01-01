# Macro: {from,far}
$execute rotated 0 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 20 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 40 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 60 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 80 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 100 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 120 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 140 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 160 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 180 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 200 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 220 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 240 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 260 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 280 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 300 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 320 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute rotated 340 0 positioned ^ ^ ^$(far) run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~0.2 ~ 0.15 0.1 0.15 0.1 3
$execute as @e[distance=$(from)..$(far),type=!#mobs:not_hit,tag=!mobs.mob,tag=!phantom_driver,tag=!mobs.minion] at @s unless block ~ ~-0.3 ~ #minecraft:air run damage @s $COLOSSUS_WAVE minecraft:mob_attack by @n[type=mannequin,tag=mobs.colossus,distance=..64]
