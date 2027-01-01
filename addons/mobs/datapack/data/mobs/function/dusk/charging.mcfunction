# A thin line shows where it goes. It follows you until he locks it: from then on it stays, and turns bright
execute unless entity @s[tag=mobs.busy] run return run function mobs:dusk/charge_ends
execute if entity @s[tag=mobs.sighted] as @n[type=marker,tag=mobs.sight] at @s run return run function mobs:dusk/line_bright
function mobs:dusk/goal
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^0.4 ^2.4 ^1.6 facing entity @e[type=marker,tag=mobs.goal,limit=1] feet run function mobs:dusk/line
