# 次に来る N の倍数の gametime を、それぞれの #re_util_tcN に入れる
# load のたびに実行するので、途中で tick が飛んで (データパックの無効化など) 一致しなくなっても、次の読み込みで元に戻る
# 倍数に合わせるので、何度読み込み直しても発火するtickはずれない
# 毎tickの処理 (tick_control/tick) は今までと同じで、コマンド数は増えない

execute store result score #re_util_gametime re_util run time query gametime

# 次の倍数 = (gametime + N) / N * N  (gametime ちょうどは含めない)
scoreboard players set #re_util_tc_div re_util 2
scoreboard players operation #re_util_tc2 re_util = #re_util_gametime re_util
scoreboard players operation #re_util_tc2 re_util += #re_util_tc_div re_util
scoreboard players operation #re_util_tc2 re_util /= #re_util_tc_div re_util
scoreboard players operation #re_util_tc2 re_util *= #re_util_tc_div re_util

scoreboard players set #re_util_tc_div re_util 4
scoreboard players operation #re_util_tc4 re_util = #re_util_gametime re_util
scoreboard players operation #re_util_tc4 re_util += #re_util_tc_div re_util
scoreboard players operation #re_util_tc4 re_util /= #re_util_tc_div re_util
scoreboard players operation #re_util_tc4 re_util *= #re_util_tc_div re_util

scoreboard players set #re_util_tc_div re_util 10
scoreboard players operation #re_util_tc10 re_util = #re_util_gametime re_util
scoreboard players operation #re_util_tc10 re_util += #re_util_tc_div re_util
scoreboard players operation #re_util_tc10 re_util /= #re_util_tc_div re_util
scoreboard players operation #re_util_tc10 re_util *= #re_util_tc_div re_util

scoreboard players set #re_util_tc_div re_util 20
scoreboard players operation #re_util_tc20 re_util = #re_util_gametime re_util
scoreboard players operation #re_util_tc20 re_util += #re_util_tc_div re_util
scoreboard players operation #re_util_tc20 re_util /= #re_util_tc_div re_util
scoreboard players operation #re_util_tc20 re_util *= #re_util_tc_div re_util

scoreboard players set #re_util_tc_div re_util 100
scoreboard players operation #re_util_tc100 re_util = #re_util_gametime re_util
scoreboard players operation #re_util_tc100 re_util += #re_util_tc_div re_util
scoreboard players operation #re_util_tc100 re_util /= #re_util_tc_div re_util
scoreboard players operation #re_util_tc100 re_util *= #re_util_tc_div re_util

scoreboard players set #re_util_tc_div re_util 200
scoreboard players operation #re_util_tc200 re_util = #re_util_gametime re_util
scoreboard players operation #re_util_tc200 re_util += #re_util_tc_div re_util
scoreboard players operation #re_util_tc200 re_util /= #re_util_tc_div re_util
scoreboard players operation #re_util_tc200 re_util *= #re_util_tc_div re_util

scoreboard players reset #re_util_gametime re_util
scoreboard players reset #re_util_tc_div re_util
