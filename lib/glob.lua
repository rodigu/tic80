---@version 0.1
---@meta glob

---@module 'vectic'

--- tic80 screen width
WID = 240
--- tic80 screen height
HEI=136

---@type fun(c0:number,c1:number):nil
function pal(c0,c1)
 if(c0==nil and c1==nil)then for i=0,15 do poke4(0x3FF0*2+i,i)end
 else poke4(0x3FF0*2+c0,c1) end
end

---@type fun(array:table<number,number>,value:number)
---@return number|nil index of `value` in `array` (`nil` if not found)
function indexOf(array, value)
 for i, v in ipairs(array) do
  if v == value then return i end
 end
 return nil
end

---@param txt string text to print
---@param x number x position in screen
---@param y number y position in screen
---@param scale number scale of the text
---@param color number text color
---@param notcenter boolean whether text should be center-positioned (left aligned when false)
function CPrint(txt,x,y,scale,color,notcenter)
 local w=print(txt,WID,HEI,color,true,scale,true)
 if notcenter then w=0 end
 return print(txt,x-w/2,y,color,true,scale,true)
end

---@param inputstr string to be split
---@param sep string|nil separator, assumes ` ` (space) if not provided
---@return table<number,string> table with components of `inputstr` after split
function splitStr (inputstr, sep)
 if sep == nil then
  sep = "%s"
 end
 local t={}
 for str in string.gmatch(inputstr, "([^"..sep.."]+)") do
  table.insert(t, str)
 end
 return t
end
