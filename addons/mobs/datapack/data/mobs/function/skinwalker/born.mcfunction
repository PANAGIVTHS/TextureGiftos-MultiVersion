scoreboard players set @s mobs.wait 0
scoreboard players set @s mobs.glance 0
scoreboard players set @s mobs.as 0
scoreboard players set @s mobs.prey -1
scoreboard players set @s mobs.caught 0
scoreboard players set @s mobs.exposed 0
scoreboard players set @s mobs.escapes 0
function phantom:api/remember {key:"original",value:"@a[tag=mobs.pid_0]"}
function phantom:api/remember {key:"prey",value:"@a[tag=mobs.pid_0]"}
