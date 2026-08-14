local toolName = "TNS|Betaflight setup|TNE"
chdir("/SCRIPTS/BF")

apiVersion = 0
mcuId = nil

local run = nil
local scriptsCompiled = assert(loadScript("COMPILE/scripts_compiled.lua"))()

if scriptsCompiled then
    protocol = assert(loadScript("protocols.lua"))()
    radio = assert(loadScript("radios.lua"))().msp
    assert(loadScript(protocol.mspTransport))()
    assert(loadScript("MSP/common.lua"))()
    features = assert(loadScript("features.lua"))()

    -- Stand in for a flight controller when there is none. edgetx.yml marks
    -- SCRIPTS/BFSimulator `dev: true`, so it is absent on a radio and this
    -- loadScript returns nil; the getVersion check keeps it out of the way
    -- even on a card that has it.
    local _, rv = getVersion()
    if string.sub(rv, -5) == "-simu" then
        local mock = loadScript("/SCRIPTS/BFSimulator/bfsimulator.lua")
        if mock then
            mock()
        end
    end

    run = assert(loadScript("ui.lua"))()
else
    run = assert(loadScript("COMPILE/compile.lua"))()
end

return { run = run }
