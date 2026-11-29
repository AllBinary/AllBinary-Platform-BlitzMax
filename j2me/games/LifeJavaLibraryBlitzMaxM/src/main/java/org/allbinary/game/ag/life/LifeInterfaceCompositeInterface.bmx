' Generated Code Do Not Modify
' package org.allbinary.game.ag.life
' juses Life

Interface LifeInterfaceCompositeInterface
    Method getLifeInterface:Life()
End Interface

Type LifeInterfaceCompositeInterface_S
    Global jinst:LifeInterfaceCompositeInterface_S

    Function jc:LifeInterfaceCompositeInterface_S()
        If jinst = Null Then
            jinst = New LifeInterfaceCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

