' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses FrictionData

Type RaceTrackFrictionProperties Extends JObject
    Field ROAD_FRICTION_NOMINATOR_RaceTrackFrictionProperties:Int
    Field GROUND_FRICTION_NOMINATOR_RaceTrackFrictionProperties:Int
    

    Method jinit_RaceTrackFrictionProperties:RaceTrackFrictionProperties(roadFriction:Int, groundFriction:Int)
        Self.ROAD_FRICTION_NOMINATOR_RaceTrackFrictionProperties = FrictionData_S.getFrictionDenominator() - roadFriction
        Self.GROUND_FRICTION_NOMINATOR_RaceTrackFrictionProperties = FrictionData_S.getFrictionDenominator() - groundFriction
        Return Self
    End Method
    

    Method getRoadFrictionNominator:Int()
        Return Self.ROAD_FRICTION_NOMINATOR_RaceTrackFrictionProperties
    End Method
    

    Method getGroundFrictionNominator:Int()
        Return Self.GROUND_FRICTION_NOMINATOR_RaceTrackFrictionProperties
    End Method
End Type

Type RaceTrackFrictionProperties_S
    Global jinst:RaceTrackFrictionProperties_S

    Function jc:RaceTrackFrictionProperties_S()
        If jinst = Null Then
            jinst = New RaceTrackFrictionProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

