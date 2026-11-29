' Generated Code Do Not Modify
' package org.allbinary.direction
' juses Direction

Interface DirectionCompositeInterface
    Method getDirection:Direction()
End Interface

Type DirectionCompositeInterface_S
    Global jinst:DirectionCompositeInterface_S

    Function jc:DirectionCompositeInterface_S()
        If jinst = Null Then
            jinst = New DirectionCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

