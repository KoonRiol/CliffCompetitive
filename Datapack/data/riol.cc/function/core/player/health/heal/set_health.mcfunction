#> riol.cc:core/player/health/heal/set_health
#
#
#
# @within function riol.cc:core/player/health/heal/_

attribute @s max_health modifier remove riol_api:heal
$attribute @s max_health modifier add riol_api:heal $(Health) add_value
effect give @s instant_health 1 25 true