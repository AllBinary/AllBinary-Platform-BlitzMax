' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses AnimationInterfaceFactoryInterface AnimationBehaviorFactory Animation Exception NullAnimationFactory ScaleProperties

Type CompoundAnimationInterfaceFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field basicAnimationInterfaceFactoryInterfaceArrayP:AnimationInterfaceFactoryInterface[]
    Field animationBehaviorFactory_t:AnimationBehaviorFactory
    

    Method jinit_CompoundAnimationInterfaceFactory:CompoundAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[], animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.basicAnimationInterfaceFactoryInterfaceArrayP = basicAnimationInterfaceFactoryInterfaceArray
        Self.animationBehaviorFactory_t = animationBehaviorFactory_l
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local size:Int = Self.basicAnimationInterfaceFactoryInterfaceArrayP.Length
        Local animationInterfaceArray:Animation[] = Self.createArray(size)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            animationInterfaceArray[index] = Self.basicAnimationInterfaceFactoryInterfaceArrayP[index].getInstance(instanceId)
                index :+ 1
            Wend
        End If
        Return Self.createAnimation(animationInterfaceArray)
    End Method
    

    Method createArray:Animation[](size:Int)
        Return NullAnimationFactory_S.getFactoryInstance().EMPTY_ARRAY
    End Method
    

    Method createAnimation:Animation(animationInterfaceArray:Animation[])
        Return NullAnimationFactory_S.getFactoryInstance().getInstance(0)
    End Method
    

    Method getBasicAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[]()
        Return Self.basicAnimationInterfaceFactoryInterfaceArrayP
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
        Local size:Int = Self.basicAnimationInterfaceFactoryInterfaceArrayP.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Self.basicAnimationInterfaceFactoryInterfaceArrayP[index].setInitialScale(scaleProperties_l)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type CompoundAnimationInterfaceFactory_S
    Global jinst:CompoundAnimationInterfaceFactory_S

    Function jc:CompoundAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New CompoundAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

