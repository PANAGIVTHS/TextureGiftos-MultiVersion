attribute @s armor base set 30
attribute @s armor_toughness base set 20
function mobs:more/heal {by:35,to:75}
playsound minecraft:block.deepslate.place hostile @a ~ ~ ~ 1.5 0.5
particle minecraft:block{block_state:"minecraft:deepslate"} ~ ~1 ~ 0.7 0.8 0.7 0.1 40
