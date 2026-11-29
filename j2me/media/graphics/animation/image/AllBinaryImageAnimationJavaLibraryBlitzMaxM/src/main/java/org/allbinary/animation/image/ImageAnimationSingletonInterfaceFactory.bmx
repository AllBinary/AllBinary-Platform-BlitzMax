' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses SingletonAnimationInterfaceFactory ImageAnimation AnimationFrameToImageUtil AnimationBehavior Animation Exception

Type ImageAnimationSingletonInterfaceFactory Extends SingletonAnimationInterfaceFactory
    

    Method jinit_ImageAnimationSingletonInterfaceFactory:ImageAnimationSingletonInterfaceFactory(animationInterface:Animation, width:Int, height:Int)
        Self.jinit_SingletonAnimationInterfaceFactory(New ImageAnimation.jinit_ImageAnimation(AnimationFrameToImageUtil_S.getInstance().getInstanceWH(width, height, animationInterface), AnimationBehavior_S.getInstance()))
        Return Self
    End Method
End Type

Type ImageAnimationSingletonInterfaceFactory_S
    Global jinst:ImageAnimationSingletonInterfaceFactory_S

    Function jc:ImageAnimationSingletonInterfaceFactory_S()
        If jinst = Null Then
            jinst = New ImageAnimationSingletonInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

