' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses AdjustedImageArrayRotationAnimation CacheableInterface ImageArrayRotationAnimationInfo AnimationBehavior Exception NullUtil StringUtil

Type ImageArrayRotationAnimationCacheable Extends AdjustedImageArrayRotationAnimation Implements CacheableInterface
    

    Method jinit_ImageArrayRotationAnimationCacheable:ImageArrayRotationAnimationCacheable(anyType:Object, animationBehavior_l:AnimationBehavior)
        Self.jinit_AdjustedImageArrayRotationAnimation((ImageArrayRotationAnimationInfo(anyType)).getImageArray(), (ImageArrayRotationAnimationInfo(anyType)).getAngleInfoP(), (ImageArrayRotationAnimationInfo(anyType)).getTotalAngle(), (ImageArrayRotationAnimationInfo(anyType)).getDx(), (ImageArrayRotationAnimationInfo(anyType)).getDy(), animationBehavior_l)
        Return Self
    End Method
    

    Method getKey:Object()
        Return NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Method toString:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
End Type

Type ImageArrayRotationAnimationCacheable_S
    Global jinst:ImageArrayRotationAnimationCacheable_S

    Function jc:ImageArrayRotationAnimationCacheable_S()
        If jinst = Null Then
            jinst = New ImageArrayRotationAnimationCacheable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

