#> riol.cc:core/player/health/heal/set_health
#
#
#
# @within function riol.cc:core/player/health/heal/_

attribute @s max_health modifier remove riol_api:heal
$attribute @s max_health modifier add riol_api:heal $(Health) add_value
effect give @s[type=!#minecraft:undead] instant_health 1 100 true
effect give @s[type=#minecraft:undead] instant_damage 1 100 true