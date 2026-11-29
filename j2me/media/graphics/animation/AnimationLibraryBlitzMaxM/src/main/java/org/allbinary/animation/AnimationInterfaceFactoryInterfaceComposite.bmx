' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterfaceFactoryInterface NullAnimationFactory Animation Exception ScaleProperties

Type AnimationInterfaceFactoryInterfaceComposite Extends JObject Implements AnimationInterfaceFactoryInterface
    Field animationInterfaceFactoryInterfaceArray_AnimationInterfaceFactoryInterfaceComposite:AnimationInterfaceFactoryInterface[]
    

    Method jinit_AnimationInterfaceFactoryInterfaceComposite:AnimationInterfaceFactoryInterfaceComposite(basicAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[])
        Self.animationInterfaceFactoryInterfaceArray_AnimationInterfaceFactoryInterfaceComposite = basicAnimationInterfaceFactoryInterfaceArray
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return NullAnimationFactory_S.getFactoryInstance().getInstance(0)
    End Method
    

    Method getAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[]()
        Return Self.animationInterfaceFactoryInterfaceArray_AnimationInterfaceFactoryInterfaceComposite
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type AnimationInterfaceFactoryInterfaceComposite_S
    Global jinst:AnimationInterfaceFactoryInterfaceComposite_S

    Function jc:AnimationInterfaceFactoryInterfaceComposite_S()
        If jinst = Null Then
            jinst = New AnimationInterfaceFactoryInterfaceComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

