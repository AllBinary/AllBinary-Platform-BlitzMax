' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonFireResource Extends TouchButtonResource
    

    Method jinit_TouchButtonFireResource:TouchButtonFireResource()
        Self.jinit_TouchButtonResource("/touch_button_fire_64_by_64.png", "/touch_button_fire_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonFireResource_S
    Global jinst:TouchButtonFireResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonFireResource_S()
        If jinst = Null Then
            jinst = New TouchButtonFireResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonFireResource.jinit_TouchButtonFireResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonFireResource_S.jc().instance
    End Function
End Type

