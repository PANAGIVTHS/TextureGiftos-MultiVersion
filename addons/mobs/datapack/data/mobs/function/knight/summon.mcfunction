# Usage: execute positioned 10 64 10 run function mobs:knight/summon
function phantom:api/summon {profile:"Knight",speed:0.29,health:$KNIGHT_HEALTH,reach:3}
execute as @e[type=mannequin,tag=phantom_clone,distance=..2] if score @s phantom.id = #global phantom.uid_global run function mobs:knight/init
