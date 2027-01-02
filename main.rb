# owner: Rauchmn, license: BSD-3-Clause
# this is the engine for powering .math files, please include this file if making a .math file working
# a .math file is plain text
# both .math and .maths file are recognized as the same format
  
file = "12 / 2 * 1.5" # whatever you want
convert = file.chars
allow = ["+","-","*","/","(",")"," ","."] # the whitelist
begin
    Float((convert - allow).join("")) # this prevents non-math operations and ruby will throw an error
    return eval(file) # this evals the math 
rescue
    return "NaN" # if not a number
end
