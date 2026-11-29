' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses AnimationInterfaceFactoryInterface AnimationBehaviorFactory IndexedAnimation Animation Exception SimultaneousCompoundIndexAnimation ScaleProperties

Type SimultaneousCompoundIndexAnimationInterfaceFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field basicAnimationInterfaceFactoryInterfaceArray_SimultaneousCompoundIndexAnimationInterfaceFactory:AnimationInterfaceFactoryInterface[]
    Field animationBehaviorFactory_SimultaneousCompoundIndexAnimationInterfaceFactory_t:AnimationBehaviorFactory
    

    Method jinit_SimultaneousCompoundIndexAnimationInterfaceFactory:SimultaneousCompoundIndexAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[], animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.basicAnimationInterfaceFactoryInterfaceArray_SimultaneousCompoundIndexAnimationInterfaceFactory = basicAnimationInterfaceFactoryInterfaceArray
        Self.animationBehaviorFactory_SimultaneousCompoundIndexAnimationInterfaceFactory_t = animationBehaviorFactory_l
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local size:Int = Self.basicAnimationInterfaceFactoryInterfaceArray_SimultaneousCompoundIndexAnimationInterfaceFactory.Length
        Local animationInterfaceArray:IndexedAnimation[] = New IndexedAnimation[size]
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            animationInterfaceArray[index] = IndexedAnimation(Self.basicAnimationInterfaceFactoryInterfaceArray_SimultaneousCompoundIndexAnimationInterfaceFactory[index].getInstance(instanceId))
                index :+ 1
            Wend
        End If
        Return Self.getOrCreate(animationInterfaceArray)
    End Method
    

    Method getOrCreate:Animation(animationInterfaceArray:IndexedAnimation[])
        Return New SimultaneousCompoundIndexAnimation.jinit_SimultaneousCompoundIndexAnimation(animationInterfaceArray, Self.animationBehaviorFactory_SimultaneousCompoundIndexAnimationInterfaceFactory_t.getOrCreateInstance())
    End Method
    

    Method getBasicAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[]()
        Return Self.basicAnimationInterfaceFactoryInterfaceArray_SimultaneousCompoundIndexAnimationInterfaceFactory
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type SimultaneousCompoundIndexAnimationInterfaceFactory_S
    Global jinst:SimultaneousCompoundIndexAnimationInterfaceFactory_S

    Function jc:SimultaneousCompoundIndexAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New SimultaneousCompoundIndexAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

