' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses CommonStrings RuntimeException BasicArrayList Exception MultipassState

Type GeographicPathFinderBase Extends JObject
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicPathFinderBase()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_GeographicPathFinderBase:GeographicPathFinderBase()
        Self.jfields_GeographicPathFinderBase()
        Return Self
    End Method
    

    Method searchTotalPath:BasicArrayList(startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList, totalPaths:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method searchTotalPathN:BasicArrayList(startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList, totalPaths:Int, multipassState_l:MultipassState)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type GeographicPathFinderBase_S
    Global jinst:GeographicPathFinderBase_S
    Field NULL_GEOGRAPHIC_PATH_FINDER_BASE:GeographicPathFinderBase

    Function jc:GeographicPathFinderBase_S()
        If jinst = Null Then
            jinst = New GeographicPathFinderBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GEOGRAPHIC_PATH_FINDER_BASE = New GeographicPathFinderBase.jinit_GeographicPathFinderBase()
    End Method
End Type

