# It has listened to what houses, animals and people sound like
execute store result score #voice mobs.x run random value 1..8
execute if score #voice mobs.x matches 1 run playsound minecraft:block.wooden_door.open hostile @a[distance=..40] ~ ~1 ~ 1.5 0.8
execute if score #voice mobs.x matches 2 run playsound minecraft:block.chest.open hostile @a[distance=..40] ~ ~1 ~ 1.5 0.7
execute if score #voice mobs.x matches 3 run playsound minecraft:entity.cat.ambient hostile @a[distance=..40] ~ ~1 ~ 1.5 0.5
execute if score #voice mobs.x matches 4 run playsound minecraft:entity.villager.no hostile @a[distance=..40] ~ ~1 ~ 1.5 0.5
execute if score #voice mobs.x matches 5 run playsound minecraft:entity.player.hurt hostile @a[distance=..40] ~ ~1 ~ 1.5 0.6
execute if score #voice mobs.x matches 6 run playsound minecraft:block.wooden_pressure_plate.click_on hostile @a[distance=..40] ~ ~1 ~ 1.5 0.5
execute if score #voice mobs.x matches 7 run playsound minecraft:entity.wandering_trader.ambient hostile @a[distance=..40] ~ ~1 ~ 1.5 0.5
execute if score #voice mobs.x matches 8 run playsound minecraft:entity.baby_villager.ambient hostile @a[distance=..40] ~ ~1 ~ 1.5 0.5
