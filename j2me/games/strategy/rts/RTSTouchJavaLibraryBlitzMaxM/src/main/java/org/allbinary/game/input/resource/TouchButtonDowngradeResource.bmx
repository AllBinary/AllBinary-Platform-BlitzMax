' Generated Code Do Not Modify
' package org.allbinary.game.input.resource
' juses TouchButtonResource

Type TouchButtonDowngradeResource Extends TouchButtonResource
    

    Method jinit_TouchButtonDowngradeResource:TouchButtonDowngradeResource()
        Self.jinit_TouchButtonResource("/touch_button_downgrade_64_by_64.png", "/touch_button_downgrade_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonDowngradeResource_S
    Global jinst:TouchButtonDowngradeResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonDowngradeResource_S()
        If jinst = Null Then
            jinst = New TouchButtonDowngradeResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonDowngradeResource.jinit_TouchButtonDowngradeResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonDowngradeResource_S.jc().instance
    End Function
End Type

