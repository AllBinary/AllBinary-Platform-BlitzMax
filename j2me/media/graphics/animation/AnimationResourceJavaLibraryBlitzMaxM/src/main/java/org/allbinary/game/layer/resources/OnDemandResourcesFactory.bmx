' Generated Code Do Not Modify
' package org.allbinary.game.layer.resources
' juses OnDemandResources

Type OnDemandResourcesFactory Extends JObject

    Method jinit_OnDemandResourcesFactory:OnDemandResourcesFactory()
        Return Self
    End Method
    

    Method size:Int()
        Return 0
    End Method
    

    Method remove:OnDemandResources(layerId:Int)
        Return OnDemandResources_S.jc().NULL_ON_DEMAND_RESOURCES
    End Method
End Type

Type OnDemandResourcesFactory_S
    Global jinst:OnDemandResourcesFactory_S

    Function jc:OnDemandResourcesFactory_S()
        If jinst = Null Then
            jinst = New OnDemandResourcesFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

