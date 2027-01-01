# Usage: execute positioned 10 64 10 run function mobs:troll/summon
function phantom:api/summon {profile:"Troll",speed:0.2,health:$TROLL_HEALTH,reach:4}
execute as @e[type=mannequin,tag=phantom_clone,distance=..2] if score @s phantom.id = #global phantom.uid_global run function mobs:troll/init
