local isSecret = issecretvalue or function() return false end

local function ReadSkills()
    local api = C_SkillInfo
    local skills = {}
    local expanded = {}
    local category = "Other Skills"
    local count = api.GetNumSkillLines()
    local index = 1

    while not isSecret(count) and index <= count do
        local line = api.GetSkillLineInfo(index)
        if line and not isSecret(line.isHeader) then
            if line.isHeader then
                if not isSecret(line.name) and type(line.name) == "string" and line.name ~= "" then
                    category = line.name
                end
                if not isSecret(line.isCollapsed) and line.isCollapsed then
                    expanded[#expanded + 1] = index
                    api.ExpandSkillHeader(index)
                    count = api.GetNumSkillLines()
                end
            else
                local name, rank, cap = line.name, line.rank, line.maxRank
                local parent = line.parentSkillLineID
                if not (isSecret(name) or isSecret(rank) or isSecret(cap) or isSecret(parent))
                    and (parent or 0) == 0 and name ~= "" and cap > 0 then
                    skills[#skills + 1] = { name, ("%d/%d"):format(rank, cap), category }
                end
            end
        end
        index = index + 1
    end

    -- Restore the Skills window's categories in reverse so their indexes stay valid.
    for i = #expanded, 1, -1 do
        api.CollapseSkillHeader(expanded[i])
    end
    return skills
end

local function ShowSkills(tooltip)
    tooltip:AddLine("Known Skills")
    local skills = ReadSkills()
    local previousCategory
    for _, skill in ipairs(skills) do
        if skill[3] ~= previousCategory then
            tooltip:AddLine(" ")
            tooltip:AddLine(skill[3], 1, 0.82, 0.25)
            previousCategory = skill[3]
        end
        tooltip:AddDoubleLine(skill[1], skill[2], 1, 1, 1, 1, 1, 1)
    end
    if #skills == 0 then
        tooltip:AddLine("No skill ranks available.", 0.7, 0.7, 0.7)
    end
end

local function RegisterBroker()
    local broker = LibStub and LibStub("LibDataBroker-1.1", true)
    if not broker then return false end

    broker:NewDataObject("Known Skills", {
        type = "data source",
        label = "Known Skills",
        text = "Skills",
        icon = 133741,
        OnTooltipShow = ShowSkills,
    })
    return true
end

if not RegisterBroker() then
    local loader = CreateFrame("Frame")
    loader:RegisterEvent("PLAYER_LOGIN")
    loader:SetScript("OnEvent", function(self)
        self:UnregisterEvent("PLAYER_LOGIN")
        RegisterBroker()
    end)
end
