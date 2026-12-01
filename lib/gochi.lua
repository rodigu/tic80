---@version 0.2

---@meta Gochi

---@alias SysID string
--- system id
---@alias CmpID string
--- component id
---@alias EtyID string
--- entity id

---@class Cmp
--- component class, holds only data related to the system it is used by
---@field id CmpID component identifier

---@class Ety<T>
--- entity class, holds many components
---@field id EtyID
---@field cmps table<CmpID,T> entity components

---@class Sys<T>
---@field id SysID
---@field etys table<EtyID,Ety<T>>
---@field run fun()

---@type fun(s:Sys,e:Ety<Cmp>,c:Cmp)
--- registers entity to system. inserts component into `e.cmps`
local function rg_ety(s, e, c)
  if s.etys[e.id] ~= nil then
    error('entity id [' .. e.id .. '] already in use within system [' .. s.id .. ']')
  end
  if e.cmps[c.id] ~= nil then
      error('component id [' .. c.id .. '] already in use within entity [' .. e.id .. ']')
  end
  e.cmps[c.id] = c
  s.etys[e.id] = e
end
