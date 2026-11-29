' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResource

Type TouchButtonGenericActionResource Extends TouchButtonResource
    

    Method jinit_TouchButtonGenericActionResource:TouchButtonGenericActionResource()
        Self.jinit_TouchButtonResource("/touch_button_generic_action_64_by_64.png", "/touch_button_generic_action_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonGenericActionResource_S
    Global jinst:TouchButtonGenericActionResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonGenericActionResource_S()
        If jinst = Null Then
            jinst = New TouchButtonGenericActionResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonGenericActionResource.jinit_TouchButtonGenericActionResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonGenericActionResource_S.jc().instance
    End Function
End Type

