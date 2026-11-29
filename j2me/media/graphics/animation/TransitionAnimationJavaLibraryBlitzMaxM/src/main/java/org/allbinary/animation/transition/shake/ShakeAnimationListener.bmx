' Generated Code Do Not Modify
' package org.allbinary.animation.transition.shake
' juses ShakeEvent

Type ShakeAnimationListener Extends JObject

    Method jinit_ShakeAnimationListener:ShakeAnimationListener()
        Return Self
    End Method
    

    Method onSmallShakeEvent()
    End Method
    

    Method onMediumShakeEvent()
    End Method
    

    Method onLargeShakeEvent()
    End Method
    

    Method onShakeEvent(shakeEvent_l:ShakeEvent)
    End Method
    

    Method getType:Int()
        Return 0
    End Method
End Type

Type ShakeAnimationListener_S
    Global jinst:ShakeAnimationListener_S

    Function jc:ShakeAnimationListener_S()
        If jinst = Null Then
            jinst = New ShakeAnimationListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

