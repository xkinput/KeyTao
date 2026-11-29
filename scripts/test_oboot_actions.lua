local directory = assert(arg[1], "expected temporary Rime directory")
local path = directory .. "/.keytao-action.json"
rime_api = { get_user_data_dir = function() return directory end }
local process = dofile("rime/lua/oboot_processor.lua").func
local candidate = { type = "table", text = 'a"b', start = 0, _end = 3 }
candidate.get_genuine = function() return candidate end
local context = {
  input = "bgx",
  clear = function(self) self.input = "" end,
  get_selected_candidate = function() return candidate end,
}
local env = { engine = { context = context, schema = { schema_id = "keytao" } } }
local function press(repr)
  return process({ release = function() return false end, repr = function() return repr end }, env)
end
local function claim()
  local file = assert(io.open(path))
  local data = file:read("*a")
  file:close()
  assert(os.remove(path))
  return data
end

assert(press("space") == 2 and context.input == "bgx")
assert(press("Shift+Control+E") == 1 and context.input == "")
assert(claim() == [[{"action":"edit_code_order","schema":"keytao","code":"bgx","word":"a\"b"}]])
context.input = "bgx"
candidate.type = "completion"
assert(press("Shift+Control+E") == 2 and not io.open(path))
context.input = "ozz"
candidate.type = "oboot_add_word"
assert(press("Return") == 1 and context.input == "")
assert(claim() == [[{"action":"add_user_word","schema":"keytao"}]])
context.input = "ozz"
directory = directory .. "/absent"
assert(press("space") == 1 and context.input == "ozz")
print("oboot action self-check passed")
