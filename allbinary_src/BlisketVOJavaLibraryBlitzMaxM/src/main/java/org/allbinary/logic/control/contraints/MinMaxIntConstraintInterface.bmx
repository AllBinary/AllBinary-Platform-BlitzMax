' Generated Code Do Not Modify
' package org.allbinary.logic.control.contraints
' juses

Interface MinMaxIntConstraintInterface
    Method getMax:Int()
    Method getMin:Int()
    Method setMax(max:Int)
    Method setMin(min:Int)
End Interface

Type MinMaxIntConstraintInterface_S
    Global jinst:MinMaxIntConstraintInterface_S

    Function jc:MinMaxIntConstraintInterface_S()
        If jinst = Null Then
            jinst = New MinMaxIntConstraintInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

