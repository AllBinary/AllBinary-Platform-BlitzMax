' Generated Code Do Not Modify
' package org.allbinary.logic.math.permutations
' juses Visitor StringMaker NullUtil CommonSeps JSystem

Type IntPermutationVisitor Extends Visitor
    Field data:Int[]
    Field stringBuilder_IntPermutationVisitor_t:StringMaker

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_IntPermutationVisitor()
        Self.stringBuilder_IntPermutationVisitor_t = New StringMaker.jinit_StringMaker()
    End Method
    

    Method jinit_IntPermutationVisitor:IntPermutationVisitor(data:Int[])
        Self.jinit_Visitor()
        Self.jfields_IntPermutationVisitor()
        Self.data = data
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Self.stringBuilder_IntPermutationVisitor_t.delete_(0, Self.stringBuilder_IntPermutationVisitor_t.length())
        Self.print(Self.data, Self.stringBuilder_IntPermutationVisitor_t)
        Return NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Method print(data:Int[])
        Local stringBuilder:StringMaker = New StringMaker.jinit_StringMaker()
        Self.print(data, stringBuilder)
    End Method
    

    Method print(data:Int[], stringBuilder:StringMaker)
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local size:Int = data.Length
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            stringBuilder.appendint(data[i])
            stringBuilder.append(commonSeps_l.SPACE)
                i :+ 1
            Wend
        End If
        JR.out_println(stringBuilder.toString())
    End Method
End Type

Type IntPermutationVisitor_S
    Global jinst:IntPermutationVisitor_S

    Function jc:IntPermutationVisitor_S()
        If jinst = Null Then
            jinst = New IntPermutationVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

