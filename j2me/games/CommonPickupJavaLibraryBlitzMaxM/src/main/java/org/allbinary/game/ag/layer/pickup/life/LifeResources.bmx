' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.life
' juses

Type LifeResources Extends JObject
    Field RESOURCE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LifeResources()
        Self.RESOURCE = "life_drop_20_by_20.png"
    End Method
    

    Method jinit_LifeResources:LifeResources()
        Self.jfields_LifeResources()
        Return Self
    End Method
End Type

Type LifeResources_S
    Global jinst:LifeResources_S
    Field SINGLETON:LifeResources

    Function jc:LifeResources_S()
        If jinst = Null Then
            jinst = New LifeResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New LifeResources.jinit_LifeResources()
    End Method
    

    Function getInstance:LifeResources()
        Return LifeResources_S.jc().SINGLETON
    End Function
End Type

