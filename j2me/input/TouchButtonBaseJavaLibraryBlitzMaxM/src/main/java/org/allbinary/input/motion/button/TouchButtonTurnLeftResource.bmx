' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonTurnLeftResource Extends TouchButtonResource
    

    Method jinit_TouchButtonTurnLeftResource:TouchButtonTurnLeftResource()
        Self.jinit_TouchButtonResource("/touch_button_turn_left_arrow_64_by_64.png", "/touch_button_turn_left_arrow_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonTurnLeftResource_S
    Global jinst:TouchButtonTurnLeftResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonTurnLeftResource_S()
        If jinst = Null Then
            jinst = New TouchButtonTurnLeftResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonTurnLeftResource.jinit_TouchButtonTurnLeftResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonTurnLeftResource_S.jc().instance
    End Function
End Type

