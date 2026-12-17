#
#
#
#
#

### 攻撃者がいるダメージ。
$execute if data storage riol_api: Output.Array[-1].entityType{_:Player} run damage @s $(Damage) riol.cc:attack by @a[scores={OhMyDatID=$(attackerID)},limit=1]
$execute if data storage riol_api: Output.Array[-1].entityType{_:Mob} if entity @e[scores={OhMyDatID=$(attackerID)},limit=1] run damage @s $(Damage) riol.cc:attack by @e[scores={OhMyDatID=$(attackerID)},limit=1]
$execute if data storage riol_api: Output.Array[-1].entityType{_:Mob} unless entity @e[scores={OhMyDatID=$(attackerID)},limit=1] run damage @s $(Damage) riol.cc:attack