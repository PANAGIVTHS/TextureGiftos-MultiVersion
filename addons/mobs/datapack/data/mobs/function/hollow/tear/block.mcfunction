# Not what nobody could break with their hands, and nothing that somebody keeps their things in
execute if block ~ ~ ~ #mobs:open run return 0
execute if block ~ ~ ~ #mobs:holds run return 0
setblock ~ ~ ~ air destroy
particle minecraft:poof ~ ~ ~ 0.4 0.4 0.4 0.05 10
