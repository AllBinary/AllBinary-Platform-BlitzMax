' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses

Type RTSGameStrings Extends JObject
    Field DRAG_TO_SPOT:String
    Field NOT_YOURS:String
    Field NEW_UNIT:String
    Field NEW_WAYPOINT:String
    Field BUILDING:String
    Field UPGRADE:String
    Field DOWNGRADE:String
    Field NO_MONEY:String
    Field SPOT_TAKEN:String
    Field BUILDING_COLLISION:String
    Field STRUCTURE_TO_CLOSE:String
    Field MAP_EDGE:String
    Field ROAD_COLLISION:String
    Field SELECT_BUILD_SPOT:String
    Field BUILD_ON_PATH:String
    Field DRAGGABLE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSGameStrings()
        Self.DRAG_TO_SPOT = "Please Drag"
        Self.NOT_YOURS = "Not Yours"
        Self.NEW_UNIT = "New Unit"
        Self.NEW_WAYPOINT = "New Waypoint"
        Self.BUILDING = "Building"
        Self.UPGRADE = "Upgrading"
        Self.DOWNGRADE = "Downgrading"
        Self.NO_MONEY = "Not Enough Money"
        Self.SPOT_TAKEN = "Spot Taken"
        Self.BUILDING_COLLISION = "Building Collision"
        Self.STRUCTURE_TO_CLOSE = "Building To Close"
        Self.MAP_EDGE = "Map Edge"
        Self.ROAD_COLLISION = "Road Collision"
        Self.SELECT_BUILD_SPOT = "Select Build Spot"
        Self.BUILD_ON_PATH = "Not On Path"
        Self.DRAGGABLE = "Draggable"
    End Method

    Method jinit_RTSGameStrings:RTSGameStrings()
        Self.jfields_RTSGameStrings()
        Return Self
    End Method
End Type

Type RTSGameStrings_S
    Global jinst:RTSGameStrings_S
    Field instance:RTSGameStrings

    Function jc:RTSGameStrings_S()
        If jinst = Null Then
            jinst = New RTSGameStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RTSGameStrings.jinit_RTSGameStrings()
    End Method
    

    Function getInstance:RTSGameStrings()
        Return RTSGameStrings_S.jc().instance
    End Function
End Type

