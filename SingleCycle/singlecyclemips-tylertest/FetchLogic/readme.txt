Fetch Logic
===========

PC --> PC+4 (most commands)

OR

PC --> PC = [PC[31-0]][ra] + [Imm]

OR

PC --> PC = (SignExt[Imm << 2])
