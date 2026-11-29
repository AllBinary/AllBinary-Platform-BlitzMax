' Generated Code Do Not Modify
' package org.allbinary.logic.control.contraints.price
' juses MinMaxDoubleConstraintInterface

Interface PriceConstraintInterface Extends MinMaxDoubleConstraintInterface
End Interface

Type PriceConstraintInterface_S
    Global jinst:PriceConstraintInterface_S

    Function jc:PriceConstraintInterface_S()
        If jinst = Null Then
            jinst = New PriceConstraintInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

