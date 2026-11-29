' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonStartResource Extends TouchButtonResource
    

    Method jinit_TouchButtonStartResource:TouchButtonStartResource()
        Self.jinit_TouchButtonResource("/touch_button_start_64_by_64.png", "/touch_button_start_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonStartResource_S
    Global jinst:TouchButtonStartResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonStartResource_S()
        If jinst = Null Then
            jinst = New TouchButtonStartResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonStartResource.jinit_TouchButtonStartResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonStartResource_S.jc().instance
    End Function
End Type

