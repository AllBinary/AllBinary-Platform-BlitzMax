' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses SimpleGeographicMap GeographicMapInterface MathUtil BasicGeographicMapCellPositionFactory GeographicMapCellPositionFactoryInterface GeographicMapCellTypeFactory JInteger AllBinaryTiledLayer BasicColor GeographicMapCellPositionBaseFactory Exception GeographicMapCellPosition SimpleGeographicMapCellPositionFactory BasicArrayList ABLayer GeographicMapCellType

Type BasicGeographicMap Extends SimpleGeographicMap Implements GeographicMapInterface
    Field mathUtil_BasicGeographicMap_t:MathUtil
    Field geographicMapCellPositionFactory_BasicGeographicMap:BasicGeographicMapCellPositionFactory
    Field geographicMapCellPositionFactoryInterface_BasicGeographicMap_t:GeographicMapCellPositionFactoryInterface
    Field geographicMapCellTypeFactory_BasicGeographicMap_t:GeographicMapCellTypeFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGeographicMap()
        Self.mathUtil_BasicGeographicMap_t = MathUtil_S.getInstance()
    End Method
    

    Method jinit_BasicGeographicMap:BasicGeographicMap(id:JInteger, name:String, cellTypeIdToGeographicMapCellType:Int[], tiledLayer:AllBinaryTiledLayer, foregroundBasicColor:BasicColor, backgroundBasicColor:BasicColor, geographicMapCellPositionFactoryInterface_l:GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory_l:GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory_l:GeographicMapCellTypeFactory)
        Self.jinit_SimpleGeographicMap(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
        Self.jfields_BasicGeographicMap()
        Self.geographicMapCellPositionFactoryInterface_BasicGeographicMap_t = geographicMapCellPositionFactoryInterface_l
        Self.geographicMapCellPositionFactory_BasicGeographicMap = geographicMapCellPositionBaseFactory_l.getInstance(Self)
        Self.geographicMapCellTypeFactory_BasicGeographicMap_t = geographicMapCellTypeFactory_l
        Return Self
    End Method
    

    Method getCellPosition:GeographicMapCellPosition(direction:Int, oldGeographicMapCellPosition:GeographicMapCellPosition)
        Select direction
        Case 0
                Local jhaN69902:Int = oldGeographicMapCellPosition.getColumn() - 1; Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN69902, oldGeographicMapCellPosition.getRow())
        Case 1
                Local jhaN69985:Int = oldGeographicMapCellPosition.getColumn() + 1; Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN69985, oldGeographicMapCellPosition.getRow())
        Case 2
                Local jhaN70068:Int = oldGeographicMapCellPosition.getColumn(); Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70068, oldGeographicMapCellPosition.getRow() - 1)
        Case 3
                Local jhaN70151:Int = oldGeographicMapCellPosition.getColumn(); Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70151, oldGeographicMapCellPosition.getRow() + 1)
        Default
                Throw New Exception.jinit_Exception("Only Four Directions")
        End Select
        Return Null
    End Method
    

    Method getCellPositionNoThrow:GeographicMapCellPosition(direction:Int, oldGeographicMapCellPosition:GeographicMapCellPosition)
        Select direction
        Case 0
                If (oldGeographicMapCellPosition.getColumn() - 1) >= 0 Then
                    Local jhaN70442:Int = oldGeographicMapCellPosition.getColumn() - 1; Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70442, oldGeographicMapCellPosition.getRow())
                Else
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                End If
                If (oldGeographicMapCellPosition.getColumn() + 1) < Self.getAllBinaryTiledLayer().getColumns() Then
                    Local jhaN70612:Int = oldGeographicMapCellPosition.getColumn() + 1; Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70612, oldGeographicMapCellPosition.getRow())
                Else
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                End If
                If (oldGeographicMapCellPosition.getRow() - 1) >= 0 Then
                    Local jhaN70767:Int = oldGeographicMapCellPosition.getColumn(); Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70767, oldGeographicMapCellPosition.getRow() - 1)
                Else
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                End If
                If (oldGeographicMapCellPosition.getRow() + 1) < Self.getAllBinaryTiledLayer().getRows() Then
                    Local jhaN70937:Int = oldGeographicMapCellPosition.getColumn(); Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70937, oldGeographicMapCellPosition.getRow() + 1)
                Else
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                End If
                Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Case 1
                If (oldGeographicMapCellPosition.getColumn() + 1) < Self.getAllBinaryTiledLayer().getColumns() Then
                    Local jhaN70612:Int = oldGeographicMapCellPosition.getColumn() + 1; Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70612, oldGeographicMapCellPosition.getRow())
                Else
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                End If
                If (oldGeographicMapCellPosition.getRow() - 1) >= 0 Then
                    Local jhaN70767:Int = oldGeographicMapCellPosition.getColumn(); Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70767, oldGeographicMapCellPosition.getRow() - 1)
                Else
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                End If
                If (oldGeographicMapCellPosition.getRow() + 1) < Self.getAllBinaryTiledLayer().getRows() Then
                    Local jhaN70937:Int = oldGeographicMapCellPosition.getColumn(); Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70937, oldGeographicMapCellPosition.getRow() + 1)
                Else
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                End If
                Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Case 2
                If (oldGeographicMapCellPosition.getRow() - 1) >= 0 Then
                    Local jhaN70767:Int = oldGeographicMapCellPosition.getColumn(); Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70767, oldGeographicMapCellPosition.getRow() - 1)
                Else
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                End If
                If (oldGeographicMapCellPosition.getRow() + 1) < Self.getAllBinaryTiledLayer().getRows() Then
                    Local jhaN70937:Int = oldGeographicMapCellPosition.getColumn(); Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70937, oldGeographicMapCellPosition.getRow() + 1)
                Else
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                End If
                Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Case 3
                If (oldGeographicMapCellPosition.getRow() + 1) < Self.getAllBinaryTiledLayer().getRows() Then
                    Local jhaN70937:Int = oldGeographicMapCellPosition.getColumn(); Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(jhaN70937, oldGeographicMapCellPosition.getRow() + 1)
                Else
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                End If
                Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Default
                Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        End Select
        Return Null
    End Method
    

    Method isOfFourDirections:Int(oldGeographicMapCellPosition:GeographicMapCellPosition, newGeographicMapCellPosition:GeographicMapCellPosition)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < 4
            If newGeographicMapCellPosition = Self.getCellPositionNoThrow(index, oldGeographicMapCellPosition) Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Method
    

    Method getCellPositionAtXY:GeographicMapCellPosition(x:Int, y:Int)
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = Self.getAllBinaryTiledLayer()
        Local i_column:Int = Self.mathUtil_BasicGeographicMap_t.abs(x / JR.nzI(allBinaryTiledLayer_l.getCellHeight()))
        Local i_row:Int = Self.mathUtil_BasicGeographicMap_t.abs(y / JR.nzI(allBinaryTiledLayer_l.getCellWidth()))
        Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(i_column, i_row)
    End Method
    

    Method getCellPositionAtXYNoThrow:GeographicMapCellPosition(x:Int, y:Int)
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = Self.getAllBinaryTiledLayer()
        Local i_column:Int = Self.mathUtil_BasicGeographicMap_t.abs(x / JR.nzI(allBinaryTiledLayer_l.getCellHeight()))
        Local i_row:Int = Self.mathUtil_BasicGeographicMap_t.abs(y / JR.nzI(allBinaryTiledLayer_l.getCellWidth()))
        If (allBinaryTiledLayer_l.getColumns() > i_column) And (allBinaryTiledLayer_l.getRows() > i_row) Then
            Try
                Return Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(i_column, i_row)
            Catch e:Exception
                Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
            End Try
        Else
            Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        End If
        Return Null
    End Method
    

    Method isOnMap:Int(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = Self.getAllBinaryTiledLayer()
        Local i_column:Int = geographicMapCellPosition_l.getColumn()
        Local i_row:Int = geographicMapCellPosition_l.getRow()
        If (allBinaryTiledLayer_l.getColumns() > i_column) And (allBinaryTiledLayer_l.getRows() > i_row) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method getCellPositionAtNoThrow:BasicArrayList(x:Int, y:Int, x2:Int, y2:Int, geographicMapCellPositionList:BasicArrayList)
        geographicMapCellPositionList.clear()
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = Self.getAllBinaryTiledLayer()
        Local i_columnMin:Int = Self.mathUtil_BasicGeographicMap_t.abs(x / JR.nzI(allBinaryTiledLayer_l.getCellHeight()))
        Local i_rowMin:Int = Self.mathUtil_BasicGeographicMap_t.abs(y / JR.nzI(allBinaryTiledLayer_l.getCellWidth()))
        Local i_columnMax:Int = Self.mathUtil_BasicGeographicMap_t.abs(x2 / JR.nzI(allBinaryTiledLayer_l.getCellHeight())) + 1
        Local i_rowMax:Int = Self.mathUtil_BasicGeographicMap_t.abs(y2 / JR.nzI(allBinaryTiledLayer_l.getCellWidth())) + 1
        If 1 Then
            Local columnIndex:Int = i_columnMin
            #jl2
            While columnIndex < i_columnMax
            If 1 Then
                Local rowIndex:Int = i_rowMin
                #jl3
                While rowIndex < i_rowMax
                If (allBinaryTiledLayer_l.getColumns() > columnIndex) And (allBinaryTiledLayer_l.getRows() > rowIndex) Then
                    geographicMapCellPositionList.add(Self.geographicMapCellPositionFactory_BasicGeographicMap.getAt(columnIndex, rowIndex))
                End If
                    rowIndex :+ 1
                Wend
            End If
                columnIndex :+ 1
            Wend
        End If
        Return geographicMapCellPositionList
    End Method
    

    Method getCellPositionsAt:Int(layer_l:ABLayer, currentCellPositionArray:GeographicMapCellPosition[][], cellPositionArray:GeographicMapCellPosition[][])
        Local hasChanged:Int = False
        Local size:Int = cellPositionArray.Length
        Local size2:Int = cellPositionArray[0].Length
        Local xPortion:Int = layer_l.getXP() / JR.nzI((size - 1))
        Local yPortion:Int = layer_l.getYP() / JR.nzI((size - 1))
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            If 1 Then
                Local index2:Int = 0
                #jl5
                While index2 < size2
                Local x:Int = xPortion * index
                Local y:Int = yPortion * index
                cellPositionArray[index][index2] = Self.getCellPositionAtXY(x, y)
                If currentCellPositionArray[index][index2] <> cellPositionArray[index][index2] Then
                    hasChanged = True
                End If
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
        Return hasChanged
    End Method
    

    Method getCellTypeAtXY:GeographicMapCellType(x:Int, y:Int)
        Local cellPosition:GeographicMapCellPosition = Self.getCellPositionAtXY(x, y)
        Return Self.getCellTypeAt(cellPosition)
    End Method
    

    Method getGeographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory()
        Return Self.geographicMapCellPositionFactory_BasicGeographicMap
    End Method
    

    Method getGeographicMapCellPositionFactoryInterface:GeographicMapCellPositionFactoryInterface()
        Return Self.geographicMapCellPositionFactoryInterface_BasicGeographicMap_t
    End Method
    

    Method getGeographicMapCellTypeFactory:GeographicMapCellTypeFactory()
        Return Self.geographicMapCellTypeFactory_BasicGeographicMap_t
    End Method
    

    Method getId:JInteger()
        Return Super.getId()
    End Method
    

    Method getName:String()
        Return Super.getName()
    End Method
    

    Method reset()
        Super.reset()
    End Method
    

    Method getAllBinaryTiledLayer:AllBinaryTiledLayer()
        Return Super.getAllBinaryTiledLayer()
    End Method
    

    Method getCellTypeFromMapCellTypeInt:Int(cellTypeId:Int)
        Return Super.getCellTypeFromMapCellTypeInt(cellTypeId)
    End Method
    

    Method getCellTypeAt:GeographicMapCellType(cellPosition:GeographicMapCellPosition)
        Return Super.getCellTypeAt(cellPosition)
    End Method
    

    Method getForegroundBasicColor:BasicColor()
        Return Super.getForegroundBasicColor()
    End Method
    

    Method getBackgroundBasicColor:BasicColor()
        Return Super.getBackgroundBasicColor()
    End Method
End Type

Type BasicGeographicMap_S
    Global jinst:BasicGeographicMap_S
    Field NULL_BASIC_GEOGRAPHIC_MAP_ARRAY:BasicGeographicMap[]

    Function jc:BasicGeographicMap_S()
        If jinst = Null Then
            jinst = New BasicGeographicMap_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = New BasicGeographicMap[0]
    End Method
End Type

