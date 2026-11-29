' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.health
' juses

Type HealthResources Extends JObject
    Field RESOURCE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HealthResources()
        Self.RESOURCE = "health_drop_20_by_20.png"
    End Method
    

    Method jinit_HealthResources:HealthResources()
        Self.jfields_HealthResources()
        Return Self
    End Method
End Type

Type HealthResources_S
    Global jinst:HealthResources_S
    Field SINGLETON:HealthResources

    Function jc:HealthResources_S()
        If jinst = Null Then
            jinst = New HealthResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New HealthResources.jinit_HealthResources()
    End Method
    

    Function getInstance:HealthResources()
        Return HealthResources_S.jc().SINGLETON
    End Function
End Type

