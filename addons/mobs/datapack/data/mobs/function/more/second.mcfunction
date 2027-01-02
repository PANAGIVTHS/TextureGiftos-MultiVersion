# Once a second. Day is when the undead of the game would burn
execute store result score #clock mobs.time run time query day
scoreboard players set #day mobs.time 0
execute if score #clock mobs.time matches 0..12500 run scoreboard players set #day mobs.time 1
execute if score #clock mobs.time matches 23500.. run scoreboard players set #day mobs.time 1
# What a boss called falls apart with it
execute unless entity @e[type=mannequin,tag=mobs.rider] run bossbar set mobs:rider players
execute unless entity @e[type=mannequin,tag=mobs.brood] run bossbar set mobs:brood players
execute unless entity @e[type=mannequin,tag=mobs.warden] run bossbar set mobs:warden players
execute unless entity @e[type=mannequin,tag=mobs.wyrm] run bossbar set mobs:wyrm players
execute as @e[type=cave_spider,tag=mobs.minion] at @s unless entity @e[type=mannequin,tag=mobs.brood,distance=..64] run function mobs:brood/wither
# Players who cut crops near a scarecrow
execute as @a at @s run function mobs:scarecrow/count
execute as @e[type=marker,tag=mobs.tomb] at @s run function mobs:digger/tombs
execute if entity @e[type=mannequin,tag=mobs.rider] run scoreboard players set @e[type=skeleton,tag=mobs.horseman] mobs.time 60
execute as @e[type=skeleton_horse,tag=mobs.steed] at @s run function mobs:rider/steed
# Graves from before they were made of blocks
kill @e[type=block_display,tag=mobs.grave]
# Those who were under the ground before their hitbox went there, too
execute as @e[type=mannequin,tag=mobs.buried,tag=!mobs.gone] at @s run function mobs:more/no_body
execute as @e[type=mannequin,tag=mobs.sunken,tag=!mobs.gone] at @s run function mobs:more/no_body
# Bones, nets and the like whose zone is gone: older versions left the bones of the hands behind
execute as @e[type=item_display,tag=mobs.zone_part,tag=!mobs.false_light] at @s unless entity @e[type=marker,tag=mobs.zone,distance=..2] run kill @s
function mobs:spawn/second
