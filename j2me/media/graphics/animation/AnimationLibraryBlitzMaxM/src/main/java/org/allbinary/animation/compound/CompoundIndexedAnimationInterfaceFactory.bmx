' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses CompoundAnimationInterfaceFactory AnimationInterfaceFactoryInterface AnimationBehaviorFactory Animation CompoundIndexedAnimation

Type CompoundIndexedAnimationInterfaceFactory Extends CompoundAnimationInterfaceFactory
    

    Method jinit_CompoundIndexedAnimationInterfaceFactory:CompoundIndexedAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[], animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_CompoundAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory_l)
        Return Self
    End Method
    

    Method createArray:Animation[](size:Int)
        Return New Animation[size]
    End Method
    

    Method createAnimation:Animation(animationArray:Animation[])
        Return New CompoundIndexedAnimation.jinit_CompoundIndexedAnimation(animationArray, Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
End Type

Type CompoundIndexedAnimationInterfaceFactory_S
    Global jinst:CompoundIndexedAnimationInterfaceFactory_S

    Function jc:CompoundIndexedAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New CompoundIndexedAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

