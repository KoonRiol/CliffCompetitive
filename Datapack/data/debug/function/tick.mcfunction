# Tick停止データがあるときは止める
execute if data storage riol_api: _Debug{Tick:0b} run return fail

execute as @e[tag=debug.dummy,type=husk] run function debug:dummy/tick