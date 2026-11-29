' Generated Code Do Not Modify
' package org.allbinary.game.input.resource
' juses TouchButtonResource

Type TouchButtonUpgradeResource Extends TouchButtonResource
    

    Method jinit_TouchButtonUpgradeResource:TouchButtonUpgradeResource()
        Self.jinit_TouchButtonResource("/touch_button_upgrade_64_by_64.png", "/touch_button_upgrade_hint_64_by_64.png")
        Return Self
    End Method
End Type

Type TouchButtonUpgradeResource_S
    Global jinst:TouchButtonUpgradeResource_S
    Field instance:TouchButtonResource

    Function jc:TouchButtonUpgradeResource_S()
        If jinst = Null Then
            jinst = New TouchButtonUpgradeResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchButtonUpgradeResource.jinit_TouchButtonUpgradeResource()
    End Method
    

    Function getInstance:TouchButtonResource()
        Return TouchButtonUpgradeResource_S.jc().instance
    End Function
End Type

