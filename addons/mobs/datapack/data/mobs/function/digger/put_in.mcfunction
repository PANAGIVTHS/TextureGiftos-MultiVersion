execute positioned ^ ^-2 ^ run setblock ~ ~ ~ barrel[facing=up]{LootTable:"mobs:grave",CustomName:{text:"Coffin"}}
execute positioned ^ ^-2 ^1 run setblock ~ ~ ~ spruce_planks
# One of five was buried with 3 or 4 runes
execute store result score #runes mobs.x run random value 1..10
execute if score #runes mobs.x matches 1..2 positioned ^ ^-2 ^ run function mobs:digger/runes
