' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonUpResource Extends TouchButtonResource
    

    Method jinit_TouchButtonUpResource:TouchButtonUpResource()
        Self.jinit_TouchButtonResource("/touch_button_up_arrow_64_by_64.png", "/touch_button_up_arrow_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonUpResource_S
    Global jinst:TouchButtonUpResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonUpResource_S()
        If jinst = Null Then
            jinst = New TouchButtonUpResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonUpResource.jinit_TouchButtonUpResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonUpResource_S.jc().instance
    End Function
End Type

