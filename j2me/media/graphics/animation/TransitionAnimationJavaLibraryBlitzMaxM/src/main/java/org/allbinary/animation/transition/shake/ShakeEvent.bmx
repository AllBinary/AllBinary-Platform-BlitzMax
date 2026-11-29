' Generated Code Do Not Modify
' package org.allbinary.animation.transition.shake
' juses

Type ShakeEvent Extends JObject
    

    Method jinit_ShakeEvent:ShakeEvent()
        Return Self
    End Method
End Type

Type ShakeEvent_S
    Global jinst:ShakeEvent_S

    Function jc:ShakeEvent_S()
        If jinst = Null Then
            jinst = New ShakeEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

