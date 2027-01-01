# Macro: {key,pid}: remembers a player by their number, for the scripts
$function phantom:api/remember {key:"$(key)",value:"@a[tag=mobs.pid_$(pid)]"}
