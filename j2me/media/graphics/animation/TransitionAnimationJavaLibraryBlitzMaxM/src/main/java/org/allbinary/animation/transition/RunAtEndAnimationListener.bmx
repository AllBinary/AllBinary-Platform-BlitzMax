' Generated Code Do Not Modify
' package org.allbinary.animation.transition
' juses AnimationListenerInterface Runnable

Type RunAtEndAnimationListener Extends JObject Implements AnimationListenerInterface
    Field runnable_t:Runnable
    

    Method jinit_RunAtEndAnimationListener:RunAtEndAnimationListener(runnable_l:Runnable)
        Self.runnable_t = runnable_l
        Return Self
    End Method
    

    Method onPlatformAnimationStart()
    End Method
    

    Method onPlatformAnimationEnd()
    End Method
    

    Method onPlatformAnimationRepeat()
    End Method
End Type

Type RunAtEndAnimationListener_S
    Global jinst:RunAtEndAnimationListener_S

    Function jc:RunAtEndAnimationListener_S()
        If jinst = Null Then
            jinst = New RunAtEndAnimationListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

