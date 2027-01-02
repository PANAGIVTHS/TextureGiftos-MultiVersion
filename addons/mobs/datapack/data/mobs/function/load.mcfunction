# Which part of a model this item display is, and which mob it belongs to
scoreboard objectives add mobs.part dummy
scoreboard objectives add mobs.id dummy
# The animation it plays, and for how many ticks
scoreboard objectives add mobs.anim dummy
scoreboard objectives add mobs.time dummy
# When a model was last seen on a living mob
scoreboard objectives add mobs.seen dummy
# 0 = stands, 1 = walks, 2 = runs
scoreboard objectives add mobs.gait dummy
scoreboard objectives add mobs.x dummy
scoreboard objectives add mobs.z dummy
scoreboard objectives add mobs.hurt dummy
scoreboard objectives add mobs.red dummy
# What a mob is up to, and ticks until it may do that again
scoreboard objectives add mobs.state dummy
scoreboard objectives add mobs.rest dummy
# The Hollow: how low the ceiling is, how close it comes next, how often it was looked at, how long it waits
scoreboard objectives add mobs.low dummy
scoreboard objectives add mobs.near dummy
scoreboard objectives add mobs.squeezed dummy
scoreboard objectives add mobs.slips dummy
scoreboard objectives add mobs.glance dummy
scoreboard objectives add mobs.wait dummy
# and: how high it climbs, ticks of darkness, and ticks until it visits a bed again, is hungry again, or flees again
scoreboard objectives add mobs.lift dummy
scoreboard objectives add mobs.dark dummy
scoreboard objectives add mobs.slept dummy
scoreboard objectives add mobs.full dummy
scoreboard objectives add mobs.fled dummy
# About players: whether they died, how far they walked, and how many steps are still to be heard behind them
scoreboard objectives add mobs.deaths deathCount
scoreboard objectives add mobs.walk minecraft.custom:minecraft.walk_one_cm
scoreboard objectives add mobs.sprint minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add mobs.echo dummy
# Parrying: when a player last held a shield up and since when, how long a mob staggers, its health then, and who holds an axe
scoreboard objectives add mobs.held dummy
scoreboard objectives add mobs.raised dummy
scoreboard objectives add mobs.stun dummy
scoreboard objectives add mobs.hp dummy
scoreboard objectives add mobs.axe dummy
scoreboard objectives add mobs.chest dummy
# The Dusk Archer: marks on a player and ticks until they fade, and ticks that someone is held
scoreboard objectives add mobs.blight dummy
scoreboard objectives add mobs.marked dummy
scoreboard objectives add mobs.rooted dummy
# Which kinds despawn, see despawn/
scoreboard objectives add mobs.despawn dummy
# Our other addons read these, if they are there
scoreboard objectives add health_bars.height dummy
scoreboard objectives add damage_numbers.height dummy
team add mobs.nameless
team modify mobs.nameless nametagVisibility never
team modify mobs.nameless color dark_purple
team modify mobs.nameless friendlyFire false
team modify mobs.nameless collisionRule never
scoreboard players set #20 mobs.time 20
scoreboard players set #4 mobs.time 4
scoreboard players set #8 mobs.time 8
scoreboard players set #90 mobs.x 90
scoreboard players set #3 mobs.x 3
scoreboard players set #4 mobs.x 4
scoreboard players set #360 mobs.x 360
scoreboard players set #2 mobs.x 2
scoreboard players set #-1 mobs.x -1
execute unless score #next mobs.id matches 0.. run scoreboard players set #next mobs.id 0
schedule function mobs:check_engine 5s
function mobs:despawn/defaults
# The newer mobs: ticks that someone hangs in a web or on a rope, and how many crops a player has cut
scoreboard objectives add mobs.webbed dummy
scoreboard objectives add mobs.noosed dummy
scoreboard objectives add mobs.cut_wheat minecraft.mined:minecraft.wheat
scoreboard objectives add mobs.cut_carrots minecraft.mined:minecraft.carrots
scoreboard objectives add mobs.cut_potatoes minecraft.mined:minecraft.potatoes
scoreboard objectives add mobs.cut_beetroots minecraft.mined:minecraft.beetroots
scoreboard objectives add mobs.reaped dummy
function mobs:wild/load
# The Hollow: where its home is, which way the corner it hides behind looks, seconds until it sends for somebody again, and how often it used an opening
scoreboard objectives add mobs.home_x dummy
scoreboard objectives add mobs.fakes dummy
scoreboard objectives add mobs.spotted dummy
scoreboard objectives add mobs.hides dummy
scoreboard objectives add mobs.cools dummy
scoreboard objectives add mobs.haul dummy
scoreboard objectives add mobs.left dummy
scoreboard objectives add mobs.beat dummy
scoreboard objectives add mobs.knocks dummy
scoreboard objectives add mobs.dug dummy
scoreboard objectives add mobs.stroke dummy
scoreboard objectives add mobs.was_x dummy
scoreboard objectives add mobs.life dummy
scoreboard objectives add mobs.was_z dummy
scoreboard objectives add mobs.yaw dummy
scoreboard objectives add mobs.turned dummy
scoreboard objectives add mobs.fooled dummy
scoreboard objectives add mobs.home_y dummy
scoreboard objectives add mobs.home_z dummy
scoreboard objectives add mobs.facing dummy
scoreboard objectives add mobs.called dummy
scoreboard objectives add mobs.used dummy
scoreboard objectives add mobs.when dummy
# Arenas and camps: which one, also whom it belongs to. Players: which Hollow is theirs, where it lives, how much health it has left (in tenths), and until when they have peace
scoreboard objectives add mobs.site dummy
scoreboard objectives add mobs.mine dummy
scoreboard objectives add mobs.mine_x dummy
scoreboard objectives add mobs.mine_z dummy
scoreboard objectives add mobs.mine_hp dummy
scoreboard objectives add mobs.peace dummy
# What a player clicked on in the list of arenas, and where the last one was
scoreboard objectives add mobs.find trigger
scoreboard objectives add mobs.find_x dummy
scoreboard objectives add mobs.find_z dummy
function mobs:spawn/load
# The Skinwalker: a number for every player, whom it copied, whom it is after, whether that one sees it and for how long,
# how often it ran from a fight, and ticks that its tongue pulls a player
scoreboard objectives add mobs.pid dummy
scoreboard objectives add mobs.as dummy
scoreboard objectives add mobs.prey dummy
scoreboard objectives add mobs.caught dummy
scoreboard objectives add mobs.exposed dummy
scoreboard objectives add mobs.escapes dummy
scoreboard objectives add mobs.licked dummy
execute unless score #last mobs.pid matches 0.. run scoreboard players set #last mobs.pid 0
