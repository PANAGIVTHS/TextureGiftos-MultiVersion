tag @s add mobs.locked
tag @s add mobs.attacker
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^ ^2.9 run function mobs:troll/smash_at
tag @s remove mobs.attacker
