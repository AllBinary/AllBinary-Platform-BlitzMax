' Generated Code Do Not Modify
' package org.allbinary.logic.math.permutations
' juses Visitor StringMaker NullUtil TsUtil CommonSeps JSystem

Type ObjectPermutationVisitor Extends Visitor
    Field data:Object[]
    Field stringBuilder_ObjectPermutationVisitor_t:StringMaker

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ObjectPermutationVisitor()
        Self.stringBuilder_ObjectPermutationVisitor_t = New StringMaker.jinit_StringMaker()
    End Method
    

    Method jinit_ObjectPermutationVisitor:ObjectPermutationVisitor(data:Object[])
        Self.jinit_Visitor()
        Self.jfields_ObjectPermutationVisitor()
        Self.data = data
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Self.stringBuilder_ObjectPermutationVisitor_t.delete_(0, Self.stringBuilder_ObjectPermutationVisitor_t.length())
        Self.print(Self.data, Self.stringBuilder_ObjectPermutationVisitor_t)
        Return NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Method print(data:Object[])
        Local stringBuilder:StringMaker = New StringMaker.jinit_StringMaker()
        Self.print(data, stringBuilder)
    End Method
    

    Method print(data:Object[], stringBuilder:StringMaker)
        Local tsUtil_l:TsUtil = TsUtil_S.getInstance()
        Local size:Int = data.Length
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            stringBuilder.appendint(tsUtil_l.hashCode(data[i]))
            stringBuilder.append(CommonSeps_S.getInstance().SPACE)
                i :+ 1
            Wend
        End If
        JR.out_println(stringBuilder.toString())
    End Method
End Type

Type ObjectPermutationVisitor_S
    Global jinst:ObjectPermutationVisitor_S

    Function jc:ObjectPermutationVisitor_S()
        If jinst = Null Then
            jinst = New ObjectPermutationVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

