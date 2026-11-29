' Generated Code Do Not Modify
' package org.allbinary.animation.transition
' juses

Interface AnimationListenerInterface
    Method onPlatformAnimationStart()
    Method onPlatformAnimationEnd()
    Method onPlatformAnimationRepeat()
End Interface

Type AnimationListenerInterface_S
    Global jinst:AnimationListenerInterface_S

    Function jc:AnimationListenerInterface_S()
        If jinst = Null Then
            jinst = New AnimationListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

