' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonReverseResource Extends TouchButtonResource
    

    Method jinit_TouchButtonReverseResource:TouchButtonReverseResource()
        Self.jinit_TouchButtonResource("/touch_button_reverse_64_by_64.png", "/touch_button_reverse_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonReverseResource_S
    Global jinst:TouchButtonReverseResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonReverseResource_S()
        If jinst = Null Then
            jinst = New TouchButtonReverseResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonReverseResource.jinit_TouchButtonReverseResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonReverseResource_S.jc().instance
    End Function
End Type

