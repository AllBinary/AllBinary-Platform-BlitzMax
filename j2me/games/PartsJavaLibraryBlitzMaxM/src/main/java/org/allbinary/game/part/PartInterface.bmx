' Generated Code Do Not Modify
' package org.allbinary.game.part
' juses PaintableInterface AnimationInterfaceCompositeInterface

Interface PartInterface Extends PaintableInterface, AnimationInterfaceCompositeInterface
End Interface

Type PartInterface_S
    Global jinst:PartInterface_S

    Function jc:PartInterface_S()
        If jinst = Null Then
            jinst = New PartInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

