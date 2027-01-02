# Water and lava stay where they are, and so does what nobody could dig up with their hands
execute if block ~ ~ ~ #minecraft:air run return 0
execute if block ~ ~ ~ minecraft:water run return 0
execute if block ~ ~ ~ minecraft:lava run return 0
execute if block ~ ~ ~ #mobs:holds run return 0
setblock ~ ~ ~ air destroy
