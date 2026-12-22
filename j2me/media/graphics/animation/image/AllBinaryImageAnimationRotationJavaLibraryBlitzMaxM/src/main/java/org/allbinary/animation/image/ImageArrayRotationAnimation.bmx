' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageArrayBaseRotationAnimation ImageArrayRotationAnimationInfo AnimationBehavior Exception Image AngleInfo

Type ImageArrayRotationAnimation Extends ImageArrayBaseRotationAnimation
    Field expectedTotalFrames_ImageArrayRotationAnimation:Int
    

    Method jinit_ImageArrayRotationAnimation:ImageArrayRotationAnimation(imageArray:Image[], angleInfo_l:AngleInfo, totalAngle:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageArrayBaseRotationAnimation(imageArray, angleInfo_l, animationBehavior_l)
        Self.initImageArray(imageArray, angleInfo_l, totalAngle)
        Return Self
    End Method
    

    Method initImageArray(imageArray:Image[], angleInfo_l:AngleInfo, totalAngle:Int)
        Self.expectedTotalFrames_ImageArrayRotationAnimation = totalAngle / JR.nzI(Self.angleInfo_t.getAngleIncrementInfo().getAngleIncrement())
        Self.angleInfo_t.adjustAngle(0)
        If Self.expectedTotalFrames_ImageArrayRotationAnimation <> Self.getSize() Then
            Throw New Exception.jinit_Exception("Wrong Number of Frames")
        End If
    End Method
    

    Method setImageArray(imageArray:Image[])
        Super.setImageArray(imageArray)
        Self.angleInfo_t.adjustAngle(0)
    End Method
End Type

Type ImageArrayRotationAnimation_S
    Global jinst:ImageArrayRotationAnimation_S

    Function jc:ImageArrayRotationAnimation_S()
        If jinst = Null Then
            jinst = New ImageArrayRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createAnimation:ImageArrayRotationAnimation(anyType:Object, animationBehavior_l:AnimationBehavior)
        Local imageRotationAnimationInfo:ImageArrayRotationAnimationInfo = ImageArrayRotationAnimationInfo(anyType)
        Local jhaN72217:Image[] = imageRotationAnimationInfo.getImageArray(); Local jhaN72233:AngleInfo = imageRotationAnimationInfo.getAngleInfoP(); Return New ImageArrayRotationAnimation.jinit_ImageArrayRotationAnimation(jhaN72217, jhaN72233, imageRotationAnimationInfo.getTotalAngle(), animationBehavior_l)
    End Function
End Type

