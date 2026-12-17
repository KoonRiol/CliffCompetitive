#> riol.cc:core/damage/damage_write/add/attacker_owner
#
#
#
# @within function riol.cc:core/damage/damage_write/add/attacker

# IDをストレージ値に変換
data modify storage riol_api: Temporary.attackerID set from storage riol_api: DamageAPI.Attacker
# エンティティかプレイヤーか判断
execute if entity @s[type=!player] run data modify storage riol_api: Temporary.entityType._ set value "Mob"
execute if entity @s[type=player] run data modify storage riol_api: Temporary.entityType._ set value "Player"