' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonTurnRightResource Extends TouchButtonResource
    

    Method jinit_TouchButtonTurnRightResource:TouchButtonTurnRightResource()
        Self.jinit_TouchButtonResource("/touch_button_turn_right_arrow_64_by_64.png", "/touch_button_turn_right_arrow_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonTurnRightResource_S
    Global jinst:TouchButtonTurnRightResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonTurnRightResource_S()
        If jinst = Null Then
            jinst = New TouchButtonTurnRightResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonTurnRightResource.jinit_TouchButtonTurnRightResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonTurnRightResource_S.jc().instance
    End Function
End Type

