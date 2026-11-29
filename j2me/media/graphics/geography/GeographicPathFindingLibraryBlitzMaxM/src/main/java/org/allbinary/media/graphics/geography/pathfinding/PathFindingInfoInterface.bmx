' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses BasicArrayList GeographicPathFinderBase

Interface PathFindingInfoInterface
    Method getStartPathFindingNodeList:BasicArrayList()
    Method getEndPathFindingNodeList:BasicArrayList()
    Method getPathFinder:GeographicPathFinderBase()
End Interface

Type PathFindingInfoInterface_S
    Global jinst:PathFindingInfoInterface_S

    Function jc:PathFindingInfoInterface_S()
        If jinst = Null Then
            jinst = New PathFindingInfoInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

