' Generated Code Do Not Modify
' package org.allbinary.animation.transition.shake
' juses NoShakeAnimationListener ShakeAnimationListener

Type ShakeAnimationListenerFactory Extends JObject

    Method jinit_ShakeAnimationListenerFactory:ShakeAnimationListenerFactory()
        Return Self
    End Method
End Type

Type ShakeAnimationListenerFactory_S
    Global jinst:ShakeAnimationListenerFactory_S

    Function jc:ShakeAnimationListenerFactory_S()
        If jinst = Null Then
            jinst = New ShakeAnimationListenerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ShakeAnimationListener()
        Return New NoShakeAnimationListener.jinit_NoShakeAnimationListener()
    End Function
End Type

