# One sip of life from whoever has mobs.drained
tag @s add mobs.attacker
playsound minecraft:entity.warden.heartbeat hostile @a ~ ~ ~ 1.2 1.4
playsound minecraft:particle.soul_escape hostile @a ~ ~ ~ 4 0.5
execute as @e[tag=mobs.drained,limit=1,sort=nearest] run damage @s $NECROMANCER_DRAIN minecraft:indirect_magic by @e[type=mannequin,tag=mobs.attacker,limit=1]
function mobs:more/heal {by:12,to:100}
scoreboard players set #ray mobs.x 40
execute at @e[tag=mobs.drained,limit=1,sort=nearest] positioned ~ ~1 ~ facing entity @s eyes run function mobs:necromancer/beam
tag @e[tag=mobs.drained] remove mobs.drained
tag @s remove mobs.attacker
