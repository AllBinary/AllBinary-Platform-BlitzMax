' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses AllBinaryAndroidImageRotationAnimationFactory Image AnimationBehaviorFactory Exception

Type AllBinaryPlatformImageRotationAnimationFactory Extends AllBinaryAndroidImageRotationAnimationFactory
    

    Method jinit_AllBinaryPlatformImageRotationAnimationFactory:AllBinaryPlatformImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory, resizeCanvasForRotation:Int)
        Self.jinit_AllBinaryAndroidImageRotationAnimationFactory(image_l, width, height, angleIncrement, animationBehaviorFactory_l, resizeCanvasForRotation)
        Return Self
    End Method
End Type

Type AllBinaryPlatformImageRotationAnimationFactory_S
    Global jinst:AllBinaryPlatformImageRotationAnimationFactory_S

    Function jc:AllBinaryPlatformImageRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New AllBinaryPlatformImageRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

