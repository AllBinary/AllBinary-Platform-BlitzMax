' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonStrafeLeftResource Extends TouchButtonResource
    

    Method jinit_TouchButtonStrafeLeftResource:TouchButtonStrafeLeftResource()
        Self.jinit_TouchButtonResource("/touch_button_strafe_left_arrow_64_by_64.png", "/touch_button_strafe_left_arrow_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonStrafeLeftResource_S
    Global jinst:TouchButtonStrafeLeftResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonStrafeLeftResource_S()
        If jinst = Null Then
            jinst = New TouchButtonStrafeLeftResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonStrafeLeftResource.jinit_TouchButtonStrafeLeftResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonStrafeLeftResource_S.jc().instance
    End Function
End Type

