# Her sisters hear it
playsound minecraft:entity.parrot.imitate.phantom hostile @a ~ ~ ~ 2 1.2
playsound minecraft:entity.ghast.scream hostile @a ~ ~ ~ 0.6 1.8
execute as @s run function phantom:api/tell {who:"@e[type=mannequin,tag=mobs.harpy,distance=..40]",topic:"mobs:sisters",values:{}}
