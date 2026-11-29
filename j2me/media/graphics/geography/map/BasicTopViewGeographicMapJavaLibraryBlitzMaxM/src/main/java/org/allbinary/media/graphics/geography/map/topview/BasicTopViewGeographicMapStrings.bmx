' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.topview
' juses

Type BasicTopViewGeographicMapStrings Extends JObject
    Field DEFAULT_:String
    Field OTHER:String
    Field WALL:String
    Field OFF_MAP:String
    Field FLOOR:String
    Field DOOR:String
    Field STAIRS_UP:String
    Field STAIRS_DOWN:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicTopViewGeographicMapStrings()
        Self.DEFAULT_ = "Default"
        Self.OTHER = "Other"
        Self.WALL = "Wall"
        Self.OFF_MAP = "OffMap"
        Self.FLOOR = "Floor"
        Self.DOOR = "Door"
        Self.STAIRS_UP = "StairsUp"
        Self.STAIRS_DOWN = "StairsDown"
    End Method

    Method jinit_BasicTopViewGeographicMapStrings:BasicTopViewGeographicMapStrings()
        Self.jfields_BasicTopViewGeographicMapStrings()
        Return Self
    End Method
End Type

Type BasicTopViewGeographicMapStrings_S
    Global jinst:BasicTopViewGeographicMapStrings_S
    Field instance:BasicTopViewGeographicMapStrings

    Function jc:BasicTopViewGeographicMapStrings_S()
        If jinst = Null Then
            jinst = New BasicTopViewGeographicMapStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicTopViewGeographicMapStrings.jinit_BasicTopViewGeographicMapStrings()
    End Method
    

    Function getInstance:BasicTopViewGeographicMapStrings()
        Return BasicTopViewGeographicMapStrings_S.jc().instance
    End Function
End Type

