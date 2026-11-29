' Generated Code Do Not Modify
' package org.allbinary.animation
' juses Animation

Interface AnimationInterfaceCompositeInterface
    Method getAnimationInterface:Animation()
End Interface

Type AnimationInterfaceCompositeInterface_S
    Global jinst:AnimationInterfaceCompositeInterface_S

    Function jc:AnimationInterfaceCompositeInterface_S()
        If jinst = Null Then
            jinst = New AnimationInterfaceCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

