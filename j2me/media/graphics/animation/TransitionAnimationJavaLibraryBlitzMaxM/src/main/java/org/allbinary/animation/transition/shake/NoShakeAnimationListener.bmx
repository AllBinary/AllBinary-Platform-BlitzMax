' Generated Code Do Not Modify
' package org.allbinary.animation.transition.shake
' juses ShakeAnimationListener

Type NoShakeAnimationListener Extends ShakeAnimationListener

    Method jinit_NoShakeAnimationListener:NoShakeAnimationListener()
        Self.jinit_ShakeAnimationListener()
        Return Self
    End Method
End Type

Type NoShakeAnimationListener_S
    Global jinst:NoShakeAnimationListener_S
    Field NO_SHAKE_ANIMATION_LISTENER:ShakeAnimationListener

    Function jc:NoShakeAnimationListener_S()
        If jinst = Null Then
            jinst = New NoShakeAnimationListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NO_SHAKE_ANIMATION_LISTENER = New NoShakeAnimationListener.jinit_NoShakeAnimationListener()
    End Method
End Type

