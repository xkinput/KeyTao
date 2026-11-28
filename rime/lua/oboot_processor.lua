local function quote(value)
  return '"' .. value:gsub('[%c"\\]', function(c)
    if c == '"' or c == '\\' then return '\\' .. c end
    return string.format('\\u%04x', c:byte())
  end) .. '"'
end

local function write_action(payload)
  local dir = rime_api.get_user_data_dir()
  if type(dir) ~= "string" or dir == "" then
    return false
  end
  local path = dir:gsub("[/\\]+$", "") .. "/.keytao-action.json"
  -- Publish only after close so the host cannot claim a partial request.
  local temporary = path .. ".tmp"
  local file = io.open(temporary, "w")
  if not file then
    return false
  end
  local written = file:write(payload)
  local closed = file:close()
  if written and closed and os.rename(temporary, path) then return true end
  os.remove(temporary)
  return false
end

local function processor(key_event, env)
  local context = env.engine.context
  local code = context.input
  if code == "" or key_event:release() then
    return 2
  end
  local repr = key_event:repr()
  local edit = repr == "Shift+Control+E" or repr == "Shift+Control+e"
  if not edit and (code ~= "ozz" or (repr ~= "space" and repr ~= "Return" and repr ~= "KP_Enter")) then
    return 2
  end
  local cand = context:get_selected_candidate()
  if not cand then return 2 end
  cand = cand:get_genuine()
  local schema = quote(env.engine.schema.schema_id)
  local payload
  if edit then
    if (cand.type ~= "table" and cand.type ~= "user_table") or cand.start ~= 0
        or cand._end ~= #code or not code:match("^[a-z;]+$") then return 2 end
    payload = '{"action":"edit_code_order","schema":' .. schema ..
        ',"code":' .. quote(code) .. ',"word":' .. quote(cand.text) .. '}'
  else
    if cand.type ~= "oboot_add_word" then return 2 end
    payload = '{"action":"add_user_word","schema":' .. schema .. '}'
  end
  if write_action(payload) then
    context:clear()
  end
  return 1
end

return { func = processor }
