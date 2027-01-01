# A pool of blood that stays for a while
summon marker ~ ~ ~ {Tags:["mobs.blood","mobs.new_part"]}
scoreboard players set @e[type=marker,tag=mobs.new_part,distance=..1] mobs.time 160
tag @e[type=marker,tag=mobs.new_part,distance=..1] remove mobs.new_part
