' Generated Code Do Not Modify
' package org.allbinary.logic.control.contraints
' juses

Interface MinMaxDoubleConstraintInterface
    Method getMax:Double()
    Method getMin:Double()
    Method setMax(max:Double)
    Method setMin(min:Double)
End Interface

Type MinMaxDoubleConstraintInterface_S
    Global jinst:MinMaxDoubleConstraintInterface_S

    Function jc:MinMaxDoubleConstraintInterface_S()
        If jinst = Null Then
            jinst = New MinMaxDoubleConstraintInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

