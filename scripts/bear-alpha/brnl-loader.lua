return (function()
    local Il1lI0O = game:GetService("EncodingService")
    local lO0Il1l = "aHR0cHM6Ly9icm5sLWNkbi53YWZmbHljYXR0LndvcmtlcnMuZGV2L2xpYnJhcnkubHVh"
    local O0lI1lO = "062413c61ff5424beb41999da984143abbbb4e803f126fec3ec7fbd74405f449"

    local I1O0lIl, l1IlO0I = pcall(function()
        local O1l0IlI = buffer.tostring(
            Il1lI0O:Base64Decode(buffer.fromstring(lO0Il1l))
        )

        return game:HttpGet(O1l0IlI)
    end)

    if not I1O0lIl or type(l1IlO0I) ~= "string" then
        error("BRNL » Failed to download UI library.", 0)
    end

    local lIl0O1I, OIl1l0O = pcall(function()
        return Il1lI0O:ComputeStringHash(l1IlO0I, Enum.HashAlgorithm.Sha256)
    end)

    if not lIl0O1I or type(OIl1l0O) ~= "string" then
        error("BRNL » Integrity verification unavailable.", 0)
    end

    local I0lO1Il = OIl1l0O:gsub(".", function(lO1Il0I)
        return string.format("%02x", string.byte(lO1Il0I))
    end)

    if I0lO1Il ~= O0lI1lO then
        error("BRNL » Integrity verification failed.", 0)
    end

    local OlI0l1I = loadstring(l1IlO0I)

    if type(OlI0l1I) ~= "function" then
        error("BRNL » Failed to compile UI library.", 0)
    end

    return OlI0l1I()
end)()
