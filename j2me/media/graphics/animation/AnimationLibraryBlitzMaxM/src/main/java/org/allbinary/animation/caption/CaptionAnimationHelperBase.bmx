' Generated Code Do Not Modify
' package org.allbinary.animation.caption
' juses Animation BasicColor Graphics

Type CaptionAnimationHelperBase Extends Animation

    Method jinit_CaptionAnimationHelperBase:CaptionAnimationHelperBase()
        Self.jinit_Animation()
        Return Self
    End Method
    

    Method isShowing:Int()
        Return False
    End Method
    

    Method tick()
    End Method
    

    Method update(message:String, basicColor_l:BasicColor)
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
    End Method
End Type

Type CaptionAnimationHelperBase_S
    Global jinst:CaptionAnimationHelperBase_S
    Field INSTANCE:CaptionAnimationHelperBase

    Function jc:CaptionAnimationHelperBase_S()
        If jinst = Null Then
            jinst = New CaptionAnimationHelperBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INSTANCE = New CaptionAnimationHelperBase.jinit_CaptionAnimationHelperBase()
    End Method
End Type

