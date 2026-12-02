return function (list, value)
    if list == nil then
        return false;
    end
    for _, v in ipairs(list) do
        if v == value then
            return true
        end
    end
    return false
end
