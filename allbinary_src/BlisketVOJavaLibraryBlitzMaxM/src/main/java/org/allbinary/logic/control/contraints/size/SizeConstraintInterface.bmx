' Generated Code Do Not Modify
' package org.allbinary.logic.control.contraints.size
' juses MinMaxIntConstraintInterface

Interface SizeConstraintInterface Extends MinMaxIntConstraintInterface
End Interface

Type SizeConstraintInterface_S
    Global jinst:SizeConstraintInterface_S

    Function jc:SizeConstraintInterface_S()
        If jinst = Null Then
            jinst = New SizeConstraintInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

