' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses GameFeature

Type RaceTrackGameFeature Extends GameFeature
    

    Method jinit_RaceTrackGameFeature:RaceTrackGameFeature(name:String)
        Self.jinit_GameFeature(name)
        Return Self
    End Method
End Type

Type RaceTrackGameFeature_S
    Global jinst:RaceTrackGameFeature_S
    Field MINI_MAP:GameFeature
    Field AUTO_FINISH_AI:GameFeature

    Function jc:RaceTrackGameFeature_S()
        If jinst = Null Then
            jinst = New RaceTrackGameFeature_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MINI_MAP = New RaceTrackGameFeature.jinit_RaceTrackGameFeature("Mini Map")
        Self.AUTO_FINISH_AI = New RaceTrackGameFeature.jinit_RaceTrackGameFeature("Auto Finish AI")
    End Method
End Type

