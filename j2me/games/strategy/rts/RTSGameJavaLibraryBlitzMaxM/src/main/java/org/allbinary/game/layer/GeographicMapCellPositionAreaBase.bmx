' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses GeographicMapCellPositionAreaInterface RuntimeException GeographicMapCellPosition BasicArrayList BasicGeographicMap Exception

Type GeographicMapCellPositionAreaBase Extends JObject Implements GeographicMapCellPositionAreaInterface

    Method jinit_GeographicMapCellPositionAreaBase:GeographicMapCellPositionAreaBase()
        Return Self
    End Method
    

    Method getNextSurroundingGeographicMapCellPosition:GeographicMapCellPosition()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getOccupyingGeographicMapCellPositionList:BasicArrayList()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getSurroundingGeographicMapCellPositionList:BasicArrayList()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method update(geographicMapInterface:BasicGeographicMap)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type GeographicMapCellPositionAreaBase_S
    Global jinst:GeographicMapCellPositionAreaBase_S
    Field NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE:GeographicMapCellPositionAreaBase

    Function jc:GeographicMapCellPositionAreaBase_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionAreaBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = New GeographicMapCellPositionAreaBase.jinit_GeographicMapCellPositionAreaBase()
    End Method
End Type

