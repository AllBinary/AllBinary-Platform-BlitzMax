' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses Image AngleInfo

Type ImageArrayRotationAnimationInfo Extends JObject
    Field imageArray_ImageArrayRotationAnimationInfo:Image[]
    Field angleIncrement_ImageArrayRotationAnimationInfo:Int
    Field totalAngle_ImageArrayRotationAnimationInfo:Int
    Field dx_ImageArrayRotationAnimationInfo:Int
    Field dy_ImageArrayRotationAnimationInfo:Int
    

    Method jinit_ImageArrayRotationAnimationInfo:ImageArrayRotationAnimationInfo(imageArray:Image[], angleIncrement:Int, totalAngle:Int, dx:Int, dy:Int)
        Self.imageArray_ImageArrayRotationAnimationInfo = imageArray
        Self.angleIncrement_ImageArrayRotationAnimationInfo = angleIncrement
        Self.totalAngle_ImageArrayRotationAnimationInfo = totalAngle
        Self.dx_ImageArrayRotationAnimationInfo = dx
        Self.dy_ImageArrayRotationAnimationInfo = dy
        Return Self
    End Method
    

    Method setImageArray(imageArray:Image[])
        Self.imageArray_ImageArrayRotationAnimationInfo = imageArray
    End Method
    

    Method getImageArray:Image[]()
        Return Self.imageArray_ImageArrayRotationAnimationInfo
    End Method
    

    Method getAngleInfoP:AngleInfo()
        Return AngleInfo_S.getInstance(JR.toShort(Int(Self.angleIncrement_ImageArrayRotationAnimationInfo)))
    End Method
    

    Method setTotalAngle(totalAngle:Int)
        Self.totalAngle_ImageArrayRotationAnimationInfo = totalAngle
    End Method
    

    Method getTotalAngle:Int()
        Return Self.totalAngle_ImageArrayRotationAnimationInfo
    End Method
    

    Method setDx(dx:Int)
        Self.dx_ImageArrayRotationAnimationInfo = dx
    End Method
    

    Method getDx:Int()
        Return Self.dx_ImageArrayRotationAnimationInfo
    End Method
    

    Method setDy(dy:Int)
        Self.dy_ImageArrayRotationAnimationInfo = dy
    End Method
    

    Method getDy:Int()
        Return Self.dy_ImageArrayRotationAnimationInfo
    End Method
End Type

Type ImageArrayRotationAnimationInfo_S
    Global jinst:ImageArrayRotationAnimationInfo_S

    Function jc:ImageArrayRotationAnimationInfo_S()
        If jinst = Null Then
            jinst = New ImageArrayRotationAnimationInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

