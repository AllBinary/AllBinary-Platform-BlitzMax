' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses CompoundAnimationInterfaceFactory AnimationBehaviorFactory ForcedLogUtil AnimationInterfaceFactoryInterface RotationAnimation Animation CompoundRotationAnimation

Type CompoundRotationAnimationInterfaceFactory Extends CompoundAnimationInterfaceFactory
    

    Method jinit_CompoundRotationAnimationInterfaceFactory:CompoundRotationAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[], animationBehaviorFactory_l:AnimationBehaviorFactory)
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
        Return New CompoundRotationAnimation.jinit_CompoundRotationAnimation(RotationAnimation[](animationInterfaceArray), Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
End Type

Type CompoundRotationAnimationInterfaceFactory_S
    Global jinst:CompoundRotationAnimationInterfaceFactory_S

    Function jc:CompoundRotationAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New CompoundRotationAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

