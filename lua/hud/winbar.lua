local M = {}

-- Keep the original positions when a part is hidden; the caller owns the
-- section geometry and can test more than the total width.
function M.fit(parts, fits)
  local values, order = {}, {}
  for i, part in ipairs(parts) do
    values[i] = part.text
    order[i] = i
  end
  if fits(values) then
    return values
  end
  table.sort(order, function(a, b)
    local first, second = parts[a].priority or 100, parts[b].priority or 100
    return first < second or (first == second and a > b)
  end)
  for _, i in ipairs(order) do
    if parts[i].short then
      values[i] = parts[i].short
      if fits(values) then
        return values
      end
    end
  end
  for _, i in ipairs(order) do
    -- Leave one part for the caller's final truncation policy.
    if i == order[#order] then
      break
    end
    if values[i] ~= "" then
      values[i] = ""
      if fits(values) then
        return values
      end
    end
  end
  return values
end

return M
