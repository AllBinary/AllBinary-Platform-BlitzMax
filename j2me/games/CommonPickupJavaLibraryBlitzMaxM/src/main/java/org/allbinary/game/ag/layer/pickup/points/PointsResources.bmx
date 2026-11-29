' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.points
' juses

Type PointsResources Extends JObject
    Field RESOURCE:String
    Field RESOURCE_2:String
    Field RESOURCE_3:String
    Field RESOURCE_4:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PointsResources()
        Self.RESOURCE = "points_drop_20_by_20.png"
        Self.RESOURCE_2 = "points_2_drop_20_by_20.png"
        Self.RESOURCE_3 = "points_3_drop_20_by_20.png"
        Self.RESOURCE_4 = "points_4_drop_20_by_20.png"
    End Method
    

    Method jinit_PointsResources:PointsResources()
        Self.jfields_PointsResources()
        Return Self
    End Method
End Type

Type PointsResources_S
    Global jinst:PointsResources_S
    Field SINGLETON:PointsResources

    Function jc:PointsResources_S()
        If jinst = Null Then
            jinst = New PointsResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New PointsResources.jinit_PointsResources()
    End Method
    

    Function getInstance:PointsResources()
        Return PointsResources_S.jc().SINGLETON
    End Function
End Type

