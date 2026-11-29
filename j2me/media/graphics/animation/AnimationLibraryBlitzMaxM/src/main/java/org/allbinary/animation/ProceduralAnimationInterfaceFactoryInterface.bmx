' Generated Code Do Not Modify
' package org.allbinary.animation
' juses BasicAnimationInterfaceFactoryInterface Animation Exception

Interface ProceduralAnimationInterfaceFactoryInterface Extends BasicAnimationInterfaceFactoryInterface
    Method getInstanceAnimation:Animation(animationInterface:Animation)
End Interface

Type ProceduralAnimationInterfaceFactoryInterface_S
    Global jinst:ProceduralAnimationInterfaceFactoryInterface_S

    Function jc:ProceduralAnimationInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New ProceduralAnimationInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

