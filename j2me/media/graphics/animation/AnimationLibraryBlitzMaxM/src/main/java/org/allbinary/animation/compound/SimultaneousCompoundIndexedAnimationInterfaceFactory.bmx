' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses CompoundAnimationInterfaceFactory AnimationInterfaceFactoryInterface AnimationBehaviorFactory Animation SimultaneousCompoundIndexedAnimation

Type SimultaneousCompoundIndexedAnimationInterfaceFactory Extends CompoundAnimationInterfaceFactory
    

    Method jinit_SimultaneousCompoundIndexedAnimationInterfaceFactory:SimultaneousCompoundIndexedAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[], animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_CompoundAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory_l)
        Return Self
    End Method
    

    Method createArray:Animation[](size:Int)
        Return New Animation[size]
    End Method
    

    Method createAnimation:Animation(animationArray:Animation[])
        Return New SimultaneousCompoundIndexedAnimation.jinit_SimultaneousCompoundIndexedAnimation(animationArray, Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
End Type

Type SimultaneousCompoundIndexedAnimationInterfaceFactory_S
    Global jinst:SimultaneousCompoundIndexedAnimationInterfaceFactory_S

    Function jc:SimultaneousCompoundIndexedAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New SimultaneousCompoundIndexedAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

