function mobs:rig/strike {ahead:1.7,range:2,damage:$WEREWOLF_CLAW}
tag @s remove mobs.locked
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 1.2
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^1.3 ^1.8 run particle minecraft:sweep_attack ~ ~ ~ 0.3 0.2 0.3 0 2
