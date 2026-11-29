' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses BasicArrayList PathFindingNode GeographicMapCellPosition GPoint PointFactory BasicGeographicMap PathFindingInfo Exception

Type RaceTrackStartPointUtil Extends JObject

    Method jinit_RaceTrackStartPointUtil:RaceTrackStartPointUtil()
        Return Self
    End Method
End Type

Type RaceTrackStartPointUtil_S
    Global jinst:RaceTrackStartPointUtil_S

    Function jc:RaceTrackStartPointUtil_S()
        If jinst = Null Then
            jinst = New RaceTrackStartPointUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function get:GPoint(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, index:Int)
        Local list:BasicArrayList = pathFindingInfo_l.getStartPathFindingNodeList()
        Local startPathFindingNode:PathFindingNode = PathFindingNode(list.get(index))
        Local geographicMapCellPosition_l:GeographicMapCellPosition = startPathFindingNode.geographicMapCellPosition_t
        Local point:GPoint = geographicMapCellPosition_l.getPoint()
        Return PointFactory_S.getInstance().createXY(point.getX(), point.getY() + geographicMapInterface.getAllBinaryTiledLayer().getHalfCellHeight())
    End Function
End Type

