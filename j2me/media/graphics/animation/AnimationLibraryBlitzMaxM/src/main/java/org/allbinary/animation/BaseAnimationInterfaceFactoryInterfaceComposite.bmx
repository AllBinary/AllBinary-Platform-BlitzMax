' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterfaceFactoryInterface BasicAnimationInterfaceFactoryInterface NullAnimationFactory Animation Exception ScaleProperties

Type BaseAnimationInterfaceFactoryInterfaceComposite Extends JObject Implements AnimationInterfaceFactoryInterface
    Field basicAnimationInterfaceFactoryInterfaceArray_BaseAnimationInterfaceFactoryInterfaceComposite:BasicAnimationInterfaceFactoryInterface[]
    

    Method jinit_BaseAnimationInterfaceFactoryInterfaceComposite:BaseAnimationInterfaceFactoryInterfaceComposite(basicAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[])
        Self.basicAnimationInterfaceFactoryInterfaceArray_BaseAnimationInterfaceFactoryInterfaceComposite = basicAnimationInterfaceFactoryInterfaceArray
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return NullAnimationFactory_S.getFactoryInstance().getInstance(0)
    End Method
    

    Method getBasicAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[]()
        Return Self.basicAnimationInterfaceFactoryInterfaceArray_BaseAnimationInterfaceFactoryInterfaceComposite
    End Method
    

    Method setBasicAnimationInterfaceFactoryInterfaceArray(basicAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[])
        Self.basicAnimationInterfaceFactoryInterfaceArray_BaseAnimationInterfaceFactoryInterfaceComposite = basicAnimationInterfaceFactoryInterfaceArray
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type BaseAnimationInterfaceFactoryInterfaceComposite_S
    Global jinst:BaseAnimationInterfaceFactoryInterfaceComposite_S

    Function jc:BaseAnimationInterfaceFactoryInterfaceComposite_S()
        If jinst = Null Then
            jinst = New BaseAnimationInterfaceFactoryInterfaceComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

