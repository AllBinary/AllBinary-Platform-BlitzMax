' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses

Type FinalPositionRaceTrackFactory Extends JObject
    

    Method jinit_FinalPositionRaceTrackFactory:FinalPositionRaceTrackFactory()
        Return Self
    End Method
End Type

Type FinalPositionRaceTrackFactory_S
    Global jinst:FinalPositionRaceTrackFactory_S
    Field FIRST_POSITION:Int
    Field index:Int

    Function jc:FinalPositionRaceTrackFactory_S()
        If jinst = Null Then
            jinst = New FinalPositionRaceTrackFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.FIRST_POSITION = 1
        Self.index = FinalPositionRaceTrackFactory_S.jc().FIRST_POSITION
    End Method
    

    Function getInstance:Int()
        Return JR.postAddI(FinalPositionRaceTrackFactory_S.jc().index, 1)
    End Function
    

    Function reset()
        FinalPositionRaceTrackFactory_S.jc().index = FinalPositionRaceTrackFactory_S.jc().FIRST_POSITION
    End Function
End Type

