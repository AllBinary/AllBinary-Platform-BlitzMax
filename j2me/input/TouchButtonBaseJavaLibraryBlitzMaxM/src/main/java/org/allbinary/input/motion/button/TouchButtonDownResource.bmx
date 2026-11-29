' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonDownResource Extends TouchButtonResource
    

    Method jinit_TouchButtonDownResource:TouchButtonDownResource()
        Self.jinit_TouchButtonResource("/touch_button_down_arrow_64_by_64.png", "/touch_button_down_arrow_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonDownResource_S
    Global jinst:TouchButtonDownResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonDownResource_S()
        If jinst = Null Then
            jinst = New TouchButtonDownResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonDownResource.jinit_TouchButtonDownResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonDownResource_S.jc().instance
    End Function
End Type

