' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses BasicArrayList BasicGeographicMap GeographicMapCellHistory PathFindingInfo Exception

Interface PathGeneratorInterface
    Method createList:BasicArrayList(geographicMapInterface:BasicGeographicMap, geographicMapCellHistory_l:GeographicMapCellHistory, pathFindingInfo_l:PathFindingInfo, totalPaths:Int)
End Interface

Type PathGeneratorInterface_S
    Global jinst:PathGeneratorInterface_S

    Function jc:PathGeneratorInterface_S()
        If jinst = Null Then
            jinst = New PathGeneratorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

