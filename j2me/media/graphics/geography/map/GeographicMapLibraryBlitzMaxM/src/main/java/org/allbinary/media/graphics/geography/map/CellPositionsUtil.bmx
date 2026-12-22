' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses BasicGeographicMapCellPositionFactory GeographicMapCellPosition BasicArrayList BasicGeographicMap Exception BasicArrayListS AllBinaryTiledLayer

Type CellPositionsUtil Extends JObject
    Field reusableSingleThreadedSurroundingList_CellPositionsUtil:BasicArrayList
    Field surroundArray_CellPositionsUtil:Int[][]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CellPositionsUtil()
        Self.reusableSingleThreadedSurroundingList_CellPositionsUtil = New BasicArrayListS.jinit_BasicArrayListS(8)
        Self.surroundArray_CellPositionsUtil = [[Int(-1), Int(-1)], [Int(0), Int(-1)], [Int(1), Int(-1)], [Int(-1), Int(1)], [Int(0), Int(1)], [Int(1), Int(1)], [Int(1), Int(0)], [Int(-1), Int(0)]]
    End Method

    Method jinit_CellPositionsUtil:CellPositionsUtil()
        Self.jfields_CellPositionsUtil()
        Return Self
    End Method
    

    Method getAll:BasicArrayList(geographicMapInterface:BasicGeographicMap, topRightGeographicMapCellPosition:GeographicMapCellPosition, columns:Int, rows:Int, reusableList:BasicArrayList)
        reusableList.clear()
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        Local lastColumn:Int = topRightGeographicMapCellPosition.getColumn() + columns
        Local lastRow:Int = topRightGeographicMapCellPosition.getRow() + rows
        If ((columns > 1) And (lastColumn > geographicMapInterface.getAllBinaryTiledLayer().getColumns())) Or ((rows > 1) And (lastRow > geographicMapInterface.getAllBinaryTiledLayer().getRows())) Then
            Return reusableList
        End If
        If 1 Then
            Local rowIndex:Int = 0
            #jl1
            While rowIndex < rows
            If 1 Then
                Local columnIndex:Int = 0
                #jl2
                While columnIndex < columns
                Local jhaN69475:Int = topRightGeographicMapCellPosition.getColumn() + columnIndex; Local geographicMapCellPosition_l:GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(jhaN69475, topRightGeographicMapCellPosition.getRow() + rowIndex)
                reusableList.add(geographicMapCellPosition_l)
                    columnIndex :+ 1
                Wend
            End If
                rowIndex :+ 1
            Wend
        End If
        Return reusableList
    End Method
    

    Method getAllSurrounding:BasicArrayList(geographicMapInterface:BasicGeographicMap, occupyList:BasicArrayList, reusableList:BasicArrayList)
        reusableList.clear()
        If 1 Then
            Local index:Int = occupyList.size() - 1
            #jl3
            While index >= 0
            Local layerGeographicMapCellPosition:GeographicMapCellPosition = GeographicMapCellPosition(occupyList.get(index))
            Local surroundingGeographicMapCellPositionList:BasicArrayList = Self.getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, Self.reusableSingleThreadedSurroundingList_CellPositionsUtil)
            If 1 Then
                Local index2:Int = surroundingGeographicMapCellPositionList.size() - 1
                #jl4
                While index2 >= 0
                Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(surroundingGeographicMapCellPositionList.get(index2))
                If (Not reusableList.contains(geographicMapCellPosition_l)) And (Not occupyList.contains(geographicMapCellPosition_l)) Then
                    reusableList.add(geographicMapCellPosition_l)
                End If
                    index2 :- 1
                Wend
            End If
                index :- 1
            Wend
        End If
        Return reusableList
    End Method
    

    Method getAllSurroundingAt:BasicArrayList(geographicMapInterface:BasicGeographicMap, layerGeographicMapCellPosition:GeographicMapCellPosition, reusableSurroundingList:BasicArrayList)
        reusableSurroundingList.clear()
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local row:Int = 0
        Local column:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < 8
            column = layerGeographicMapCellPosition.getColumn() + Self.surroundArray_CellPositionsUtil[index][0]
            row = layerGeographicMapCellPosition.getRow() + Self.surroundArray_CellPositionsUtil[index][1]
            If tiledLayer.isOnTileLayer(column, row) Then
                Local geographicMapCellPosition_l:GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row)
                reusableSurroundingList.add(geographicMapCellPosition_l)
            End If
                index :+ 1
            Wend
        End If
        Return reusableSurroundingList
    End Method
End Type

Type CellPositionsUtil_S
    Global jinst:CellPositionsUtil_S
    Field instance:CellPositionsUtil

    Function jc:CellPositionsUtil_S()
        If jinst = Null Then
            jinst = New CellPositionsUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CellPositionsUtil.jinit_CellPositionsUtil()
    End Method
    

    Function getInstance:CellPositionsUtil()
        Return CellPositionsUtil_S.jc().instance
    End Function
End Type

