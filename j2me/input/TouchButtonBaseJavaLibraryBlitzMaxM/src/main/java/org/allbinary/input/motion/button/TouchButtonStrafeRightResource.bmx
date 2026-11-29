' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonStrafeRightResource Extends TouchButtonResource
    

    Method jinit_TouchButtonStrafeRightResource:TouchButtonStrafeRightResource()
        Self.jinit_TouchButtonResource("/touch_button_strafe_right_arrow_64_by_64.png", "/touch_button_strafe_right_arrow_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonStrafeRightResource_S
    Global jinst:TouchButtonStrafeRightResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonStrafeRightResource_S()
        If jinst = Null Then
            jinst = New TouchButtonStrafeRightResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonStrafeRightResource.jinit_TouchButtonStrafeRightResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonStrafeRightResource_S.jc().instance
    End Function
End Type

