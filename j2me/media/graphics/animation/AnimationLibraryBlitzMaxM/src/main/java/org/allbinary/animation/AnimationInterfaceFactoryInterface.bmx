' Generated Code Do Not Modify
' package org.allbinary.animation
' juses BasicAnimationInterfaceFactoryInterface Animation Exception ScaleProperties

Interface AnimationInterfaceFactoryInterface Extends BasicAnimationInterfaceFactoryInterface
    Method getInstance:Animation(instanceId:Int)
    Method setInitialScale(scaleProperties_l:ScaleProperties)
End Interface

Type AnimationInterfaceFactoryInterface_S
    Global jinst:AnimationInterfaceFactoryInterface_S

    Function jc:AnimationInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New AnimationInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

