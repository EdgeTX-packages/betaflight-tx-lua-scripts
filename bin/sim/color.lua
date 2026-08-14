-- The colour counterpart to bw.lua, on a 480x272 TX16S. Screenshots land in
-- obj/sim-color/.
--
-- Two uses. Normally it walks the LVGL renderer. Set useLvgl to false in
-- bf.lua and it walks the same radio through the lcd.* fallback instead, which
-- is the only way to see what a colour radio on firmware older than 2.11.4
-- gets -- there is no cached simulator image for one. The two produce
-- different screens on purpose; the shots are named for what is being done,
-- not for which page happens to be under it.
--
-- Everything here is rotary plus ENTER, no touch: the point is to prove a
-- colour radio is fully drivable without the screen, since the header's menu
-- button is touch-only and "save page" lives behind it.
--
-- TX16S has no arrow keys, and unlike gx12 a rotary step is worth 1. Getting
-- into the tool is SYS -> four tiles right to Tools -> ENTER -> ENTER on
-- Apps -> one right to "Betaflight setup", because "Betaflight CMS" sorts
-- first.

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

-- The main menu opens with "Menu" focused; one step down is the first page.
rotary(1)
wait(0.5)
key.press(KEY.ENTER)
wait(3)
screenshot(SHOT .. "02-page.png")

-- A freshly built page focuses its "Menu" row, so ENTER opens the menu without
-- touching the screen.
key.press(KEY.ENTER)
wait(1.5)
screenshot(SHOT .. "03-menu.png")

key.press(KEY.EXIT)
wait(1.5)
screenshot(SHOT .. "04-menu-back.png")

key.press(KEY.PAGEDN)
wait(3)
screenshot(SHOT .. "05-nextpage.png")

-- Past the Menu row and onto the first setting.
rotary(1)
wait(0.3)
rotary(1)
wait(0.3)
screenshot(SHOT .. "06-focus.png")

key.press(KEY.ENTER)
wait(1)
screenshot(SHOT .. "07-edit.png")

key.press(KEY.EXIT)
wait(1)
key.press(KEY.EXIT)
wait(2)
screenshot(SHOT .. "08-back.png")

exit(0)
