#> riol.assets:api/effect_particle/_
# 
#  @within function riol.cc:core/custom_effect/subtract/loop

$execute if data storage riol_api: Tmp_Slot{id:"defenseDown",name:"鎧砕き"} at @s run particle dust{color:[0.5,0.5,0.5],scale:1} ~ ~1 ~ 0.2 0.4 0.2 0 2 force @a[scores={OhMyDatID=$(owner)}]
$execute if data storage riol_api: Tmp_Slot{id:"receivedDamage",name:"脆弱"} at @s run particle dust{color:[0.2,0,0.2],scale:1} ~ ~1 ~ 0.2 0.4 0.2 0 2 force @a[scores={OhMyDatID=$(owner)}]