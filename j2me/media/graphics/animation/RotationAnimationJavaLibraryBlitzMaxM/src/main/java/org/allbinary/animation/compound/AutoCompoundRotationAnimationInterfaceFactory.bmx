' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses CompoundAnimationInterfaceFactory AnimationInterfaceFactoryInterface AnimationBehaviorFactory RotationAnimation Animation AutoCompoundRotationAnimation

Type AutoCompoundRotationAnimationInterfaceFactory Extends CompoundAnimationInterfaceFactory
    

    Method jinit_AutoCompoundRotationAnimationInterfaceFactory:AutoCompoundRotationAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[], animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_CompoundAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory_l)
        Return Self
    End Method
    

    Method createArray:Animation[](size:Int)
        Return New RotationAnimation[size]
    End Method
    

    Method createAnimation:Animation(animationInterfaceArray:Animation[])
        Return New AutoCompoundRotationAnimation.jinit_AutoCompoundRotationAnimation(RotationAnimation[](animationInterfaceArray), Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
End Type

Type AutoCompoundRotationAnimationInterfaceFactory_S
    Global jinst:AutoCompoundRotationAnimationInterfaceFactory_S

    Function jc:AutoCompoundRotationAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New AutoCompoundRotationAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

