#> riol.cc:core/player/compass/_
#
#
#
# @within function riol.cc:core/cache/_

tag @s add riol.cc.compass
data modify storage riol_api: PlayerCompass.PosX set from entity @a[sort=nearest,limit=1,tag=!riol.cc.compass] Pos[0]
data modify storage riol_api: PlayerCompass.PosY set from entity @a[sort=nearest,limit=1,tag=!riol.cc.compass] Pos[1]
data modify storage riol_api: PlayerCompass.PosZ set from entity @a[sort=nearest,limit=1,tag=!riol.cc.compass] Pos[2]
function riol.cc:core/player/compass/all with storage riol_api: PlayerCompass
data remove storage riol_api: PlayerCompass
tag @s remove riol.cc.compass