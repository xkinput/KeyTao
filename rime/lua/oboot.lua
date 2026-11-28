local conf = {
  weekday = { "星期天", "星期一", "星期二", "星期三", "星期四", "星期五", "星期六" },
  number = { "〇", "一", "二", "三", "四", "五", "六", "七", "八", "九" },
}

local function to_up(text)
  for i, value in ipairs(conf.number) do
    text = text:gsub(i - 1, value)
  end
  return text
end

local function get_up_date()
  local month_num = tonumber(os.date("%m"))
  local day_num = tonumber(os.date("%d"))

  local year = to_up(os.date("%Y"))
  local month = to_up(tostring(month_num))
  if month_num == 10 then
    month = "十"
  elseif month_num > 10 then
    month = month:gsub("^一", "十")
  end

  local day = to_up(tostring(day_num))
  if day_num == 10 then
    day = "十"
  elseif day_num % 10 == 0 then
    day = day:gsub("〇", "十")
  elseif day_num > 10 and day_num < 20 then
    day = "十" .. day:sub(4)
  elseif day_num > 20 then
    day = day:sub(1, 3) .. "十" .. day:sub(4)
  end

  return year .. "年" .. month .. "月" .. day .. "日"
end

local function get_weekday()
  local week = os.date("%w")
  return conf.weekday[week + 1]
end

local function get_root_dir()
  local source = debug.getinfo(1, "S").source or ""
  if source:sub(1, 1) ~= "@" then
    return nil
  end
  local file_path = source:sub(2)
  local dir = file_path:match("^(.*)[/\\][^/\\]+$")
  if not dir then
    return nil
  end
  return dir:match("^(.*)[/\\]lua$") or dir
end

local function read_version_text()
  local root_dir = get_root_dir()
  if not root_dir then
    return nil
  end

  local file = io.open(root_dir .. "/version.txt", "r")
  if not file then
    return nil
  end

  local version = file:read("*l")
  file:close()
  if not version or version == "" then
    return nil
  end
  return version
end

local function read_link_entries()
  local dirs = {}
  if rime_api and type(rime_api.get_user_data_dir) == "function" then
    table.insert(dirs, rime_api.get_user_data_dir())
  end
  local root_dir = get_root_dir()
  if root_dir then
    table.insert(dirs, root_dir)
  end
  if rime_api and type(rime_api.get_shared_data_dir) == "function" then
    table.insert(dirs, rime_api.get_shared_data_dir())
  end

  local file = nil
  for _, dir in ipairs(dirs) do
    if type(dir) == "string" and dir ~= "" then
      file = io.open(dir:gsub("[/\\]+$", "") .. "/keytao.link.dict.yaml", "r")
      if file then
        break
      end
    end
  end
  if not file then
    return nil
  end

  local links = {}
  local in_body = false
  for line in file:lines() do
    line = line:gsub("\r$", "")
    if not in_body then
      if line == "..." then
        in_body = true
      end
    elseif line ~= "" and line:sub(1, 1) ~= "#" then
      local text, code, weight = line:match("^([^\t]+)\t([^\t]+)\t?(.*)$")
      if text and code and code ~= "" then
        local list = links[code]
        if not list then
          list = {}
          links[code] = list
        end
        table.insert(list, { text = text, weight = tonumber(weight) or 0, order = #list + 1 })
      end
    end
  end
  file:close()

  for _, list in pairs(links) do
    table.sort(list, function(a, b)
      if a.weight ~= b.weight then
        return a.weight > b.weight
      end
      return a.order < b.order
    end)
  end
  return links
end

local version = read_version_text()

local function init(env)
  env.links = nil
  pcall(function()
    local config = env and env.engine and env.engine.schema and env.engine.schema.config
    if config and config:get_bool("oboot/enable_links") then
      env.links = read_link_entries()
    end
  end)
end

local function translator(input, seg, env)
  if input == "o" then
    yield(Candidate("oboot", seg.start, seg._end, os.date("%H:%M:%S"), "(时间 ~ej)"))
    yield(Candidate("oboot", seg.start, seg._end, os.date("%Y年%m月%d日"), "(日期 ~rq)"))
    yield(Candidate("oboot", seg.start, seg._end, get_weekday(), "(星期 ~xq)"))
    yield(Candidate("oboot", seg.start, seg._end, "添加自造词", "(自造词 ~zz)"))
    if version then
      yield(Candidate("oboot", seg.start, seg._end, version, "(版本 ~bb)"))
    end
  elseif input == "oe" then
    yield(Candidate("oboot", seg.start, seg._end, os.date("%H:%M:%S"), "(时间 ~j)"))
  elseif input == "or" then
    yield(Candidate("oboot", seg.start, seg._end, os.date("%Y年%m月%d日"), "(日期 ~q)"))
  elseif input == "ox" then
    yield(Candidate("oboot", seg.start, seg._end, get_weekday(), "(星期 ~q)"))
  elseif input == "oz" then
    yield(Candidate("oboot", seg.start, seg._end, "添加自造词", "(自造词 ~z)"))
  elseif input == "ob" and version then
    yield(Candidate("oboot", seg.start, seg._end, version, "(版本 ~b)"))
  elseif input == "oej" then
    yield(Candidate("oboot", seg.start, seg._end, os.date("%H:%M:%S"), ""))
  elseif input == "orq" then
    yield(Candidate("oboot", seg.start, seg._end, os.date("%Y年%m月%d日"), ""))
    yield(Candidate("oboot", seg.start, seg._end, os.date("%Y-%m-%d"), ""))
    yield(Candidate("oboot", seg.start, seg._end, get_up_date(), ""))
  elseif input == "oxq" then
    yield(Candidate("oboot", seg.start, seg._end, get_weekday(), ""))
  elseif input == "ozz" and seg.start == 0 then
    local cand = Candidate("oboot_add_word", seg.start, seg._end, "添加自造词", "回车/空格打开加词窗口")
    cand.quality = 100
    yield(cand)
  elseif input == "obb" and version then
    yield(Candidate("oboot", seg.start, seg._end, version, ""))
  end

  local links = env and env.links
  if links and seg.start == 0 then
    local entries = links[input]
    if entries then
      for _, entry in ipairs(entries) do
        local cand = Candidate("oboot", seg.start, seg._end, entry.text, "")
        cand.quality = 100
        yield(cand)
      end
    end
  end
end

local function fini(env)
  env.links = nil
end

return { init = init, func = translator, fini = fini }
