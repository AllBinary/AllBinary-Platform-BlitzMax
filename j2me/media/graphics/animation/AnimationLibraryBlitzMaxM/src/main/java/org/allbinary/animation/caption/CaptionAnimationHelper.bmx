' Generated Code Do Not Modify
' package org.allbinary.animation.caption
' juses CaptionAnimationHelperBase TimeDelayHelper TextAnimation StringUtil AnimationBehavior Animation NullAnimationFactory CaptionAnimation GameTickTimeDelayHelperFactory BasicColor Graphics

Type CaptionAnimationHelper Extends CaptionAnimationHelperBase
    Field timeHelper_CaptionAnimationHelper:TimeDelayHelper
    Field textAnimation_CaptionAnimationHelper_t:TextAnimation
    Field captionAnimation_CaptionAnimationHelper:Animation
    Field animation_CaptionAnimationHelper_t:Animation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CaptionAnimationHelper()
        Self.timeHelper_CaptionAnimationHelper = New TimeDelayHelper.jinit_TimeDelayHelper(620)
        Self.textAnimation_CaptionAnimationHelper_t = New TextAnimation.jinit_TextAnimation(StringUtil_S.getInstance().EMPTY_STRING, AnimationBehavior_S.getInstance())
        Self.animation_CaptionAnimationHelper_t = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
    End Method
    

    Method jinit_CaptionAnimationHelper:CaptionAnimationHelper(captionAnimation_l:Animation, captionDx:Int, captionDy:Int, dx:Int, dy:Int)
        Self.jinit_CaptionAnimationHelperBase()
        Self.jfields_CaptionAnimationHelper()
        Self.captionAnimation_CaptionAnimationHelper = New CaptionAnimation.jinit_CaptionAnimation(captionAnimation_l, Self.textAnimation_CaptionAnimationHelper_t, captionDx, captionDy, dx, dy)
        Return Self
    End Method
    

    Method isShowing:Int()
        If Self.animation_CaptionAnimationHelper_t = Self.captionAnimation_CaptionAnimationHelper Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method tick()
        If Self.timeHelper_CaptionAnimationHelper.isTime(GameTickTimeDelayHelperFactory_S.getInstance().startTime) Then
            Self.animation_CaptionAnimationHelper_t = Animation(NullAnimationFactory_S.getFactoryInstance().getInstance(0))
        End If
    End Method
    

    Method update(message:String, basicColor_l:BasicColor)
        Self.textAnimation_CaptionAnimationHelper_t.setBasicColorP(basicColor_l)
        Self.textAnimation_CaptionAnimationHelper_t.setText(message)
        Self.animation_CaptionAnimationHelper_t = Self.captionAnimation_CaptionAnimationHelper
        Self.timeHelper_CaptionAnimationHelper.setStartTimeTNT()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.animation_CaptionAnimationHelper_t.paintXY(graphics_l, x, y)
    End Method
End Type

Type CaptionAnimationHelper_S
    Global jinst:CaptionAnimationHelper_S

    Function jc:CaptionAnimationHelper_S()
        If jinst = Null Then
            jinst = New CaptionAnimationHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

