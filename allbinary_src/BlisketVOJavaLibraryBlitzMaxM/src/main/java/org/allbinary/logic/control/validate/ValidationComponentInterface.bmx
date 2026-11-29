' Generated Code Do Not Modify
' package org.allbinary.logic.control.validate
' juses TransformInterface ValidationInterface

Interface ValidationComponentInterface Extends TransformInterface, ValidationInterface
End Interface

Type ValidationComponentInterface_S
    Global jinst:ValidationComponentInterface_S

    Function jc:ValidationComponentInterface_S()
        If jinst = Null Then
            jinst = New ValidationComponentInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

