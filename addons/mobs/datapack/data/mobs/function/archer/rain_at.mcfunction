$execute positioned ~$(x) ~9 ~$(z) if block ~ ~ ~ #mobs:open run summon arrow ~ ~ ~ {Tags:["mobs.new_shot","mobs.arrow"],Motion:[0d,-1.1d,0d],damage:1.8d,pickup:0b,Fire:100s,life:1120s}
data modify entity @e[type=arrow,tag=mobs.new_shot,limit=1] Owner set from entity @s data.owner
tag @e[type=arrow,tag=mobs.new_shot] remove mobs.new_shot
