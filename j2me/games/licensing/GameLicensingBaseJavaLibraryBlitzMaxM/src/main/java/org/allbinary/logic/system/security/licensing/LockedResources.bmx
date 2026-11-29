' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses

Type LockedResources Extends JObject
    Field LOCKED_DEMO_GAME_FEATURE_RESOURCE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LockedResources()
        Self.LOCKED_DEMO_GAME_FEATURE_RESOURCE = "/locked_demo_game_feature_64_by_64.png"
    End Method

    Method jinit_LockedResources:LockedResources()
        Self.jfields_LockedResources()
        Return Self
    End Method
End Type

Type LockedResources_S
    Global jinst:LockedResources_S
    Field instance:LockedResources

    Function jc:LockedResources_S()
        If jinst = Null Then
            jinst = New LockedResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LockedResources.jinit_LockedResources()
    End Method
    

    Function getInstance:LockedResources()
        Return LockedResources_S.jc().instance
    End Function
End Type

