' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses SimpleGeographicMapCellPositionFactory GeographicMapCellPosition

Type GeographicMapCellPathHistoryInfo Extends JObject
    Field previousGeographicMapCellPosition_GeographicMapCellPathHistoryInfo:GeographicMapCellPosition
    Field previousOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo:GeographicMapCellPosition
    Field nextUnvisitedOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo:GeographicMapCellPosition
    Field nextOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo:GeographicMapCellPosition
    Field nextChosenOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo:GeographicMapCellPosition

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellPathHistoryInfo()
        Self.previousGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.previousOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.nextUnvisitedOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.nextOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.nextChosenOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
    End Method

    Method jinit_GeographicMapCellPathHistoryInfo:GeographicMapCellPathHistoryInfo()
        Self.jfields_GeographicMapCellPathHistoryInfo()
        Return Self
    End Method
    

    Method getPreviousGeographicMapCellPosition:GeographicMapCellPosition()
        Return Self.previousGeographicMapCellPosition_GeographicMapCellPathHistoryInfo
    End Method
    

    Method setPreviousGeographicMapCellPosition(previousGeographicMapCellPosition:GeographicMapCellPosition)
        Self.previousGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = previousGeographicMapCellPosition
    End Method
    

    Method getPreviousOnPathGeographicMapCellPosition:GeographicMapCellPosition()
        Return Self.previousOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo
    End Method
    

    Method setPreviousOnPathGeographicMapCellPosition(previousOnPathGeographicMapCellPosition:GeographicMapCellPosition)
        Self.previousOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = previousOnPathGeographicMapCellPosition
    End Method
    

    Method getNextUnvisitedOnPathGeographicMapCellPosition:GeographicMapCellPosition()
        Return Self.nextUnvisitedOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo
    End Method
    

    Method setNextUnvisitedOnPathGeographicMapCellPosition(nextUnvisitedOnPathGeographicMapCellPosition:GeographicMapCellPosition)
        Self.nextUnvisitedOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = nextUnvisitedOnPathGeographicMapCellPosition
    End Method
    

    Method getNextOnPathGeographicMapCellPosition:GeographicMapCellPosition()
        Return Self.nextOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo
    End Method
    

    Method setNextOnPathGeographicMapCellPosition(nextOnPathGeographicMapCellPosition:GeographicMapCellPosition)
        Self.nextOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = nextOnPathGeographicMapCellPosition
    End Method
    

    Method getNextChosenOnPathGeographicMapCellPosition:GeographicMapCellPosition()
        Return Self.nextChosenOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo
    End Method
    

    Method setNextChosenOnPathGeographicMapCellPosition(nextChosenOnPathGeographicMapCellPosition:GeographicMapCellPosition)
        Self.nextChosenOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = nextChosenOnPathGeographicMapCellPosition
    End Method
End Type

Type GeographicMapCellPathHistoryInfo_S
    Global jinst:GeographicMapCellPathHistoryInfo_S

    Function jc:GeographicMapCellPathHistoryInfo_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPathHistoryInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

