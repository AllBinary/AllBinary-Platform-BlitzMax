' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses JInteger RaceTrackFrictionProperties BasicColor

Type RaceTrackInfo Extends JObject
    Field id_RaceTrackInfo:JInteger
    Field name_RaceTrackInfo:String
    Field raceTrackFrictionProperties_RaceTrackInfo_t:RaceTrackFrictionProperties
    Field foregroundBasicColor_RaceTrackInfo:BasicColor
    Field backgroundBasicColor_RaceTrackInfo:BasicColor
    Field qualifyTime_RaceTrackInfo:Int
    Field worstContinuePosition_RaceTrackInfo:Int
    Field totalLaps_RaceTrackInfo:Int
    

    Method jinit_RaceTrackInfo:RaceTrackInfo(id:JInteger, name:String, raceTrackFrictionProperties_l:RaceTrackFrictionProperties, foregroundBasicColor:BasicColor, backgroundBasicColor:BasicColor, qualifyTime:Int, worstContinuePosition:Int, totalLaps:Int)
        Self.id_RaceTrackInfo = id
        Self.name_RaceTrackInfo = name
        Self.raceTrackFrictionProperties_RaceTrackInfo_t = raceTrackFrictionProperties_l
        Self.backgroundBasicColor_RaceTrackInfo = backgroundBasicColor
        Self.foregroundBasicColor_RaceTrackInfo = foregroundBasicColor
        Self.qualifyTime_RaceTrackInfo = qualifyTime
        Self.worstContinuePosition_RaceTrackInfo = worstContinuePosition
        Self.totalLaps_RaceTrackInfo = totalLaps
        Return Self
    End Method
    

    Method getId:JInteger()
        Return Self.id_RaceTrackInfo
    End Method
    

    Method setId(id:JInteger)
        Self.id_RaceTrackInfo = id
    End Method
    

    Method getName:String()
        Return Self.name_RaceTrackInfo
    End Method
    

    Method setName(name:String)
        Self.name_RaceTrackInfo = name
    End Method
    

    Method getQualifyTime:Int()
        Return Self.qualifyTime_RaceTrackInfo
    End Method
    

    Method setQualifyTime(qualifyTime:Int)
        Self.qualifyTime_RaceTrackInfo = qualifyTime
    End Method
    

    Method getWorstContinuePosition:Int()
        Return Self.worstContinuePosition_RaceTrackInfo
    End Method
    

    Method setWorstContinuePosition(worstContinuePosition:Int)
        Self.worstContinuePosition_RaceTrackInfo = worstContinuePosition
    End Method
    

    Method getTotalLaps:Int()
        Return Self.totalLaps_RaceTrackInfo
    End Method
    

    Method setTotalLaps(totalLaps:Int)
        Self.totalLaps_RaceTrackInfo = totalLaps
    End Method
    

    Method getForegroundBasicColor:BasicColor()
        Return Self.foregroundBasicColor_RaceTrackInfo
    End Method
    

    Method setForegroundBasicColor(foregroundBasicColor:BasicColor)
        Self.foregroundBasicColor_RaceTrackInfo = foregroundBasicColor
    End Method
    

    Method getBackgroundBasicColor:BasicColor()
        Return Self.backgroundBasicColor_RaceTrackInfo
    End Method
    

    Method setBackgroundBasicColor(backgroundBasicColor:BasicColor)
        Self.backgroundBasicColor_RaceTrackInfo = backgroundBasicColor
    End Method
    

    Method getRaceTrackFrictionProperties:RaceTrackFrictionProperties()
        Return Self.raceTrackFrictionProperties_RaceTrackInfo_t
    End Method
    

    Method setRaceTrackFrictionProperties(raceTrackFrictionProperties_l:RaceTrackFrictionProperties)
        Self.raceTrackFrictionProperties_RaceTrackInfo_t = raceTrackFrictionProperties_l
    End Method
End Type

Type RaceTrackInfo_S
    Global jinst:RaceTrackInfo_S

    Function jc:RaceTrackInfo_S()
        If jinst = Null Then
            jinst = New RaceTrackInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

