local _, _, _, _, _, _, mouse_scroll = reaper.get_action_context()
if type(mouse_scroll) ~= "number" or mouse_scroll == 0 then return end

if mouse_scroll < 0 then
    reaper.Main_OnCommand(40155, 1) -- Increase peaks size
else
    reaper.Main_OnCommand(40156, 1) -- Decrease peaks size
end
