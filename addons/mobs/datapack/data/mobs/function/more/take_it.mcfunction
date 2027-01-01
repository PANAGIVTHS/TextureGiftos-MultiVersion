# As a mob: takes what somebody threw to it, and nothing else that lies there. Then it has mobs.got_it. No gift without that,
# or it gives something for the same thing again and again. Macro: {what,much}: all of it, or one
tag @s remove mobs.got_it
$execute as @e[type=item,distance=..5] if items entity @s contents $(what) run tag @s add mobs.wanted
execute if entity @e[type=item,tag=mobs.wanted,distance=..5] run tag @s add mobs.got_it
$execute as @n[type=item,tag=mobs.wanted,distance=..5] run function mobs:more/take_$(much)
tag @e[type=item,tag=mobs.wanted,distance=..6] remove mobs.wanted
