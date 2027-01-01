# Nobody else was ever here: then it is somebody you do not know
execute store result score #line mobs.x run random value 1..8
# Another one than last time
execute if score #line mobs.x = @s mobs.lift run scoreboard players add #line mobs.x 1
execute if score #line mobs.x matches 9 run scoreboard players set #line mobs.x 1
scoreboard players operation @s mobs.lift = #line mobs.x
execute if score #line mobs.x matches 1 run data modify storage mobs: look set value {pid:0,called:"sunnyy",profile:{texture:"minecraft:entity/player/slim/sunny",model:"slim"},worn:{}}
execute if score #line mobs.x matches 2 run data modify storage mobs: look set value {pid:0,called:"kai_04",profile:{texture:"minecraft:entity/player/wide/kai",model:"wide"},worn:{}}
execute if score #line mobs.x matches 3 run data modify storage mobs: look set value {pid:0,called:"Noor12",profile:{texture:"minecraft:entity/player/slim/noor",model:"slim"},worn:{}}
execute if score #line mobs.x matches 4 run data modify storage mobs: look set value {pid:0,called:"efe",profile:{texture:"minecraft:entity/player/slim/efe",model:"slim"},worn:{}}
execute if score #line mobs.x matches 5 run data modify storage mobs: look set value {pid:0,called:"arii",profile:{texture:"minecraft:entity/player/wide/ari",model:"wide"},worn:{}}
execute if score #line mobs.x matches 6 run data modify storage mobs: look set value {pid:0,called:"zurii_",profile:{texture:"minecraft:entity/player/wide/zuri",model:"wide"},worn:{}}
execute if score #line mobs.x matches 7 run data modify storage mobs: look set value {pid:0,called:"makena7",profile:{texture:"minecraft:entity/player/slim/makena",model:"slim"},worn:{}}
execute if score #line mobs.x matches 8 run data modify storage mobs: look set value {pid:0,called:"alexx",profile:{texture:"minecraft:entity/player/slim/alex",model:"slim"},worn:{}}
execute store result score #line mobs.x run random value 1..4
execute if score #line mobs.x matches 1 run data modify storage mobs: look.worn set value {mainhand:{id:"minecraft:stone_axe",count:1},chest:{id:"minecraft:leather_chestplate",count:1}}
execute if score #line mobs.x matches 2 run data modify storage mobs: look.worn set value {mainhand:{id:"minecraft:iron_pickaxe",count:1},chest:{id:"minecraft:iron_chestplate",count:1},feet:{id:"minecraft:iron_boots",count:1}}
execute if score #line mobs.x matches 3 run data modify storage mobs: look.worn set value {mainhand:{id:"minecraft:torch",count:1},legs:{id:"minecraft:chainmail_leggings",count:1}}
execute if score #line mobs.x matches 4 run data modify storage mobs: look.worn set value {mainhand:{id:"minecraft:iron_sword",count:1},offhand:{id:"minecraft:shield",count:1},chest:{id:"minecraft:iron_chestplate",count:1},legs:{id:"minecraft:iron_leggings",count:1}}
