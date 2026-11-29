' Generated Code Do Not Modify
' package org.allbinary.direction
' juses DirectionalInterface

Interface DirectionalCompositeInterface
    Method getDirectionalInterface:DirectionalInterface()
End Interface

Type DirectionalCompositeInterface_S
    Global jinst:DirectionalCompositeInterface_S

    Function jc:DirectionalCompositeInterface_S()
        If jinst = Null Then
            jinst = New DirectionalCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

