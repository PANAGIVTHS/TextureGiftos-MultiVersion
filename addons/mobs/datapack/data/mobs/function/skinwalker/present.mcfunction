# Something it found for you
execute store result score #gift mobs.x run random value 1..4
execute if score #gift mobs.x matches 1 run return run function phantom:api/give {item:"minecraft:poppy",count:1}
execute if score #gift mobs.x matches 2 run return run function phantom:api/give {item:"minecraft:rotten_flesh",count:1}
execute if score #gift mobs.x matches 3 run return run function phantom:api/give {item:"minecraft:bone",count:1}
function phantom:api/give {item:"minecraft:apple",count:1}
