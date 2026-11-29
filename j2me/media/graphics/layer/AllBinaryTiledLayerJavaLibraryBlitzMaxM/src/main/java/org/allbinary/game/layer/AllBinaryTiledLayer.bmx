' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses ABLayer NamedInterface PaintableInterface JInteger StringMaker Graphics

Type AllBinaryTiledLayer Extends ABLayer Implements NamedInterface, PaintableInterface
    Field cellWidth_AllBinaryTiledLayer:Int
    Field cellHeight_AllBinaryTiledLayer:Int
    Field halfWidth_AllBinaryTiledLayer:Int
    Field halfHeight_AllBinaryTiledLayer:Int
    Field halfCellWidth_AllBinaryTiledLayer:Int
    Field halfCellHeight_AllBinaryTiledLayer:Int
    Field dataId_AllBinaryTiledLayer:JInteger
    

    Method jinit_AllBinaryTiledLayer:AllBinaryTiledLayer(dataId:JInteger, width:Int, height:Int, cellWidth:Int, cellHeight:Int)
        Self.jinit_ABLayer(0, 0)
        Self.dataId_AllBinaryTiledLayer = dataId
        Self.setLayerWidth(width)
        Self.setLayerHeight(height)
        Super.setPosition(0, 0, 0)
        Self.cellWidth_AllBinaryTiledLayer = cellWidth
        Self.cellHeight_AllBinaryTiledLayer = cellHeight
        Self.halfWidth_AllBinaryTiledLayer = (Self.getWidth() Sar 1)
        Self.halfHeight_AllBinaryTiledLayer = (Self.getHeight() Sar 1)
        Self.halfCellWidth_AllBinaryTiledLayer = (cellWidth Sar 1)
        Self.halfCellHeight_AllBinaryTiledLayer = (cellHeight Sar 1)
        Return Self
    End Method
    

    Method setCells(mapTwoDArray:Int[][])
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Start: r: ")
        stringBuffer.appendint(mapTwoDArray.Length)
        stringBuffer.append(" c: ")
        stringBuffer.appendint(mapTwoDArray[0].Length)
        stringBuffer.append(" rows: ")
        stringBuffer.appendint(Self.getRows())
        stringBuffer.append(" columns: ")
        stringBuffer.appendint(Self.getColumns())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "setCells")
        Local rows:Int = Self.getRows()
        Local columns:Int = Self.getColumns()
        If 1 Then
            Local col:Int = 0
            #jl1
            While col < columns
            If 1 Then
                Local row:Int = 0
                #jl2
                While row < rows
                Self.setCell(col, row, mapTwoDArray[row][col])
                    row :+ 1
                Wend
            End If
                col :+ 1
            Wend
        End If
    End Method
    

    Method updateCells(mapTwoDArray:Int[][], fromTileId:Int, toTileId:Int)
        Local rows:Int = Self.getRows()
        Local columns:Int = Self.getColumns()
        If 1 Then
            Local col:Int = 0
            #jl3
            While col < columns
            If 1 Then
                Local row:Int = 0
                #jl4
                While row < rows
                If fromTileId = mapTwoDArray[row][col] Then
                    mapTwoDArray[row][col] = toTileId
                    Self.setCell(col, row, mapTwoDArray[row][col])
                End If
                    row :+ 1
                Wend
            End If
                col :+ 1
            Wend
        End If
    End Method
    

    Method getName:String()
        Return JR.className(Self)
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
    

    Method getX2:Int()
        Return (Self.x + Self.getWidth())
    End Method
    

    Method getY2:Int()
        Return (Self.y + Self.getHeight())
    End Method
    

    Method getZ2:Int()
        Return Int((Self.z + Self.getDepth()))
    End Method
    

    Method getCellWidth:Int()
        Return Self.cellWidth_AllBinaryTiledLayer
    End Method
    

    Method getCellHeight:Int()
        Return Self.cellHeight_AllBinaryTiledLayer
    End Method
    

    Method getCell:Int(col:Int, row:Int)
        Return -1
    End Method
    

    Method getColumns:Int()
        Return -1
    End Method
    

    Method getRows:Int()
        Return -1
    End Method
    

    Method setCell(col:Int, row:Int, tileIndex:Int)
    End Method
    

    Method getHalfWidth:Int()
        Return Self.halfWidth_AllBinaryTiledLayer
    End Method
    

    Method getHalfHeight:Int()
        Return Self.halfHeight_AllBinaryTiledLayer
    End Method
    

    Method getDataId:JInteger()
        Return Self.dataId_AllBinaryTiledLayer
    End Method
    

    Method getHalfCellWidth:Int()
        Return Self.halfCellWidth_AllBinaryTiledLayer
    End Method
    

    Method getHalfCellHeight:Int()
        Return Self.halfCellHeight_AllBinaryTiledLayer
    End Method
    

    Method isOnTileLayer:Int(column:Int, row:Int)
        If (((Self.getColumns() > column) And (Self.getRows() > row)) And (row >= 0)) And (column >= 0) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method getAnimatedTile:Int(animationTileIndex:Int)
        Return animationTileIndex
    End Method
End Type

Type AllBinaryTiledLayer_S
    Global jinst:AllBinaryTiledLayer_S

    Function jc:AllBinaryTiledLayer_S()
        If jinst = Null Then
            jinst = New AllBinaryTiledLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

