' Generated Code Do Not Modify
' package org.allbinary.game.layer.unit
' juses CommonLabels

Type UnitWaypointStrings Extends JObject
    Field PATHING:String
    Field WANDERING:String
    Field THINKING:String
    Field THINKING_ABOUT_TARGET:String
    Field TARGET:String
    Field KILL:String
    Field STOP:String
    Field WAYPOINT_DESTROYED_SHORT:String
    Field WAYPOINT_DESTROYED:String
    Field ALL_VISITED_SHORT:String
    Field ALL_VISITED:String
    Field ALREADY_THERE_SHORT:String
    Field ALREADY_THERE:String
    Field NEXT_PATH_NODE:String
    Field _ALL_VISITED_SHORT:String
    Field _ALREADY_THERE_SHORT:String
    Field VISITED_MOST_OF_THE_PATH:String
    Field RETURNING_AS_WAYPOINT_PATH_LIST:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UnitWaypointStrings()
        Self.PATHING = "Pathing"
        Self.WANDERING = "Order?"
        Self.THINKING = "Thinking"
        Self.THINKING_ABOUT_TARGET = "Hmmm"
        Self.TARGET = "Target"
        Self.KILL = "Kill!"
        Self.STOP = "Stop"
        Self.WAYPOINT_DESTROYED_SHORT = "Uh Oh"
        Self.WAYPOINT_DESTROYED = "Waypoint Destroyed"
        Self.ALL_VISITED_SHORT = "Arrived"
        Self.ALL_VISITED = "All Visited"
        Self.ALREADY_THERE_SHORT = "Again?"
        Self.ALREADY_THERE = "Already There"
        Self.NEXT_PATH_NODE = CommonLabels_S.getInstance().NEXT_ + " Path Node"
        Self._ALL_VISITED_SHORT = " Arrived"
        Self._ALREADY_THERE_SHORT = " Again?"
        Self.VISITED_MOST_OF_THE_PATH = " visited most of the path"
        Self.RETURNING_AS_WAYPOINT_PATH_LIST = " returning as waypointPathsList was runningWaypointPathList"
    End Method

    Method jinit_UnitWaypointStrings:UnitWaypointStrings()
        Self.jfields_UnitWaypointStrings()
        Return Self
    End Method
End Type

Type UnitWaypointStrings_S
    Global jinst:UnitWaypointStrings_S
    Field instance:UnitWaypointStrings

    Function jc:UnitWaypointStrings_S()
        If jinst = Null Then
            jinst = New UnitWaypointStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New UnitWaypointStrings.jinit_UnitWaypointStrings()
    End Method
    

    Function getInstance:UnitWaypointStrings()
        Return UnitWaypointStrings_S.jc().instance
    End Function
End Type

