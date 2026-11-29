' Generated Code Do Not Modify
' package org.allbinary.animation
' juses IndexedAnimationInterfaceCompositeInterface RotationAnimation

Interface RotationAnimationInterfaceCompositeInterface Extends IndexedAnimationInterfaceCompositeInterface
    Method getRotationAnimationInterface:RotationAnimation()
    Method setFrame(index:Int)
End Interface

Type RotationAnimationInterfaceCompositeInterface_S
    Global jinst:RotationAnimationInterfaceCompositeInterface_S

    Function jc:RotationAnimationInterfaceCompositeInterface_S()
        If jinst = Null Then
            jinst = New RotationAnimationInterfaceCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

