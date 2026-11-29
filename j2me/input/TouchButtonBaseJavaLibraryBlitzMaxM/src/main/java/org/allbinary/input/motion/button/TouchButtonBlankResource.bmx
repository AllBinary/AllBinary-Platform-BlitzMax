' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonBlankResource Extends TouchButtonResource
    

    Method jinit_TouchButtonBlankResource:TouchButtonBlankResource()
        Self.jinit_TouchButtonResource("/touch_button_64_by_64.png", "/touch_button_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonBlankResource_S
    Global jinst:TouchButtonBlankResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonBlankResource_S()
        If jinst = Null Then
            jinst = New TouchButtonBlankResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonBlankResource.jinit_TouchButtonBlankResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonBlankResource_S.jc().instance
    End Function
End Type

