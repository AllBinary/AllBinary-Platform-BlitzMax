' Generated Code Do Not Modify
' package org.allbinary.game.identification
' juses Group

Interface GroupInterfaceCompositeInterface
    Method getGroupInterface:Group[]()
End Interface

Type GroupInterfaceCompositeInterface_S
    Global jinst:GroupInterfaceCompositeInterface_S

    Function jc:GroupInterfaceCompositeInterface_S()
        If jinst = Null Then
            jinst = New GroupInterfaceCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

