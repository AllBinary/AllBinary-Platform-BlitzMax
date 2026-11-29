' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses CompoundAnimationInterfaceFactory AnimationBehaviorFactory ForcedLogUtil AnimationInterfaceFactoryInterface RotationAnimation Animation SimultaneousCompoundRotationAnimation

Type SimultaneousCompoundRotationAnimationInterfaceFactory Extends CompoundAnimationInterfaceFactory
    

    Method jinit_SimultaneousCompoundRotationAnimationInterfaceFactory:SimultaneousCompoundRotationAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[], animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_CompoundAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory_l)
        If animationBehaviorFactory_l = AnimationBehaviorFactory_S.getInstance() Then
            ForcedLogUtil_S.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", Self)
        End If
        Return Self
    End Method
    

    Method createArray:Animation[](size:Int)
        Return New RotationAnimation[size]
    End Method
    

    Method createAnimation:Animation(animationInterfaceArray:Animation[])
        Return New SimultaneousCompoundRotationAnimation.jinit_SimultaneousCompoundRotationAnimation(RotationAnimation[](animationInterfaceArray), Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
End Type

Type SimultaneousCompoundRotationAnimationInterfaceFactory_S
    Global jinst:SimultaneousCompoundRotationAnimationInterfaceFactory_S

    Function jc:SimultaneousCompoundRotationAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New SimultaneousCompoundRotationAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

