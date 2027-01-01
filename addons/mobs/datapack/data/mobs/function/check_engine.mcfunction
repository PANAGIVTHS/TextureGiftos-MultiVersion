# An older NpcsMC datapack in the same world can take the place of the included one, and then the mobs just stand there
execute if data storage phantom:registry actions."phantom:forget" if data storage phantom:registry actions."std:wander" run return 1
tellraw @a {"text":"[Mobs] Another NpcsMC datapack in this world is too old for the mobs. Take it out of the datapacks folder (one that works is included in the mobs datapack), then reopen the world.","color":"red"}
