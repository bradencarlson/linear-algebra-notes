vim9script

normal O\content{
normal j

var line = getline('.')
var i = 0
var str = ''
var char = strcharpart(line, 0, 1)
while char != '{' && i < 50
        i = i + 1
        char = strcharpart(line, i, 1)
endwhile

i = i + 1
char = strcharpart(line, i, 1)

while char != '}' && i < 50
        str = str .. char
        i = i + 1
        char = strcharpart(line, i, 1)
endwhile

echo str

var match = search("end." .. str .. "}", 'w')

normal o
normal i}{% presentation
normal o
normal i}{% nopresentation
normal o
normal i}{% comments
normal o
normal i}
normal o

