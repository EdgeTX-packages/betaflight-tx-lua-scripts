-- The colour counterpart to bw.lua, on a 480x272 TX16S. Screenshots land in
-- obj/sim-color/.
--
-- Two uses. Normally it walks the LVGL renderer. Set useLvgl to false in
-- bf.lua and it walks the same radio through the lcd.* fallback instead, which
-- is the only way to see what a colour radio on firmware older than 2.11.4
-- gets -- there is no cached simulator image for one.
--
-- TX16S has no arrow keys: everything is rotary plus ENTER, and unlike gx12 a
-- rotary step is worth 1 here, not 2. Getting into the tool is
-- SYS -> four tiles right to Tools -> ENTER -> ENTER on Apps -> one right to
-- "Betaflight setup", because "Betaflight CMS" sorts first.

local SHOT = "obj/sim-color/"

key.press(KEY.SYS)
wait(1.5)
rotary(1)
wait(0.3)
rotary(1)
wait(0.3)
rotary(1)
wait(0.3)
rotary(1)
wait(0.5)
key.press(KEY.ENTER)
wait(1.5)
key.press(KEY.ENTER)
wait(2)
rotary(1)
wait(0.5)

-- First entry runs the COMPILE pass and exits back to the Apps list.
key.press(KEY.ENTER)
wait(30)

key.press(KEY.ENTER)
wait(6)
screenshot(SHOT .. "01-mainmenu.png")

key.press(KEY.ENTER)
wait(3)
screenshot(SHOT .. "02-profiles.png")

key.press(KEY.PAGEDN)
wait(3)
screenshot(SHOT .. "03-pids1.png")

rotary(1)
wait(0.3)
rotary(1)
wait(0.3)
screenshot(SHOT .. "04-pids1-focus.png")

key.press(KEY.ENTER)
wait(0.5)
screenshot(SHOT .. "05-pids1-edit.png")

key.press(KEY.EXIT)
wait(0.5)

key.press(KEY.PAGEDN)
wait(3)
key.press(KEY.PAGEDN)
wait(3)
screenshot(SHOT .. "06-rates.png")

key.longpress(KEY.ENTER)
wait(1)
screenshot(SHOT .. "07-popupmenu.png")

key.press(KEY.EXIT)
wait(0.5)
key.press(KEY.EXIT)
wait(2)
screenshot(SHOT .. "08-mainmenu-back.png")

exit(0)
