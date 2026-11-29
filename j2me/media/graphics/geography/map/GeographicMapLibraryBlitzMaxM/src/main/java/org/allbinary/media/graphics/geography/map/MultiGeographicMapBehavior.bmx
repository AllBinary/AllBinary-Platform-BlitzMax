' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses GeographicMapCellType BasicGeographicMap GeographicMapCellPosition Exception

Type MultiGeographicMapBehavior Extends JObject

    Method jinit_MultiGeographicMapBehavior:MultiGeographicMapBehavior()
        Return Self
    End Method
    

    Method getCellTypeAt:GeographicMapCellType[](geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], geographicMapCellPosition_l:GeographicMapCellPosition)
        Local size:Int = geographicMapInterfaceArray.Length
        Local cellType:GeographicMapCellType = GeographicMapCellType_S.jc().NULL_GEOGRAPHIC_MAP_CELL_TYPE
        If 1 Then
            Local index:Int = size
            #jl1
            While JR.preAddI(index, -1) >= 0
            cellType = geographicMapInterfaceArray[index].getCellTypeAt(geographicMapCellPosition_l)
            geographicMapCellTypeArray[index] = cellType
            Wend
        End If
        Return geographicMapCellTypeArray
    End Method
End Type

Type MultiGeographicMapBehavior_S
    Global jinst:MultiGeographicMapBehavior_S

    Function jc:MultiGeographicMapBehavior_S()
        If jinst = Null Then
            jinst = New MultiGeographicMapBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

