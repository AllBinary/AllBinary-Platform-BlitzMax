' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses AllBinaryTiledLayer TiledLayer JInteger Graphics Font CommonSeps StringMaker

Type AllBinaryJ2METiledLayer Extends AllBinaryTiledLayer
    Field tiledLayerP:TiledLayer
    Field debugColor:Int
    Field font2:Font

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryJ2METiledLayer()
        Self.font2 = Font_S.getFont(Font_S.jc().FACE_SYSTEM, Font_S.jc().STYLE_PLAIN, 4)
    End Method
    

    Method jinit_AllBinaryJ2METiledLayer:AllBinaryJ2METiledLayer(dataId:JInteger, tiledLayer_l:TiledLayer, mapTwoDArray:Int[][], debugColor:Int)
        Self.jinit_AllBinaryTiledLayer(dataId, tiledLayer_l.getWidth(), tiledLayer_l.getHeight(), tiledLayer_l.getCellWidth(), tiledLayer_l.getCellHeight())
        Self.jfields_AllBinaryJ2METiledLayer()
        Self.tiledLayerP = tiledLayer_l
        Self.debugColor = debugColor
        Self.setCells(mapTwoDArray)
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.tiledLayerP.paint(graphics_l)
    End Method
    

    Method paintDebug(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        graphics_l.setFont(Self.font2)
        graphics_l.setColor(Self.debugColor)
        Local x:Int = Self.tiledLayerP.getX()
        Local y:Int = Self.tiledLayerP.getY()
        Local firstColumn:Int = 0
        Local firstRow:Int = 0
        Local totalColumns:Int = Self.tiledLayerP.getColumns()
        Local totalRows:Int = Self.tiledLayerP.getRows()
        Local x0:Int = x
        Local tile:Int = 0
        Local tileHeight:Int = Self.tiledLayerP.getCellHeight()
        Local tileWidth:Int = Self.tiledLayerP.getCellWidth()
        Local commonSeps_l:CommonSeps = CommonSeps(CommonSeps_S.getInstance())
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        If 1 Then
            Local rowIndex:Int = firstRow
            #jl1
            While rowIndex < totalRows
            x = x0
            If 1 Then
                Local columnIndex:Int = firstColumn
                Local jfirst_jl2:Int = 1
                #jl2
                While jr_true
                    If jfirst_jl2 Then
                        jfirst_jl2 = 0
                    Else
                        columnIndex :+ 1
                        x :+ tileWidth
                    End If
                    If Not (columnIndex < totalColumns) Then Exit jl2
                tile = Self.tiledLayerP.getCell(columnIndex, rowIndex)
                If tile < 0 Then
                    tile = Self.tiledLayerP.getAnimatedTile(tile)
                End If
                If tile = 0 Then
                    Continue jl2
                End If
                tile :- 1
                stringMaker_l.delete_(0, stringMaker_l.length())
                graphics_l.drawString(stringMaker_l.appendint(columnIndex).append(commonSeps_l.COMMA).appendint(rowIndex).append(commonSeps_l.COLON).appendint(tile).toString(), x + 5, y + 10, 0)
                Wend
            End If
                rowIndex :+ 1
                y :+ tileHeight
            Wend
        End If
        graphics_l.setFont(font_l)
    End Method
    

    Method moveDXY(dx:Int, dy:Int)
        Self.tiledLayerP.move(dx, dy)
        Super.moveDXY(-dx, -dy)
    End Method
    

    Method setPosition(x:Int, y:Int, z:Int)
        Self.tiledLayerP.setPosition(x, y)
        Super.setPosition(-x, -y, z)
    End Method
    

    Method getTiledLayer:TiledLayer()
        Return Self.tiledLayerP
    End Method
    

    Method getCellWidth:Int()
        Return Self.tiledLayerP.getCellWidth()
    End Method
    

    Method getCellHeight:Int()
        Return Self.tiledLayerP.getCellHeight()
    End Method
    

    Method getCell:Int(col:Int, row:Int)
        Return Self.tiledLayerP.getCell(col, row)
    End Method
    

    Method getColumns:Int()
        Return Self.tiledLayerP.getColumns()
    End Method
    

    Method getRows:Int()
        Return Self.tiledLayerP.getRows()
    End Method
    

    Method setCell(col:Int, row:Int, index:Int)
        Self.tiledLayerP.setCell(col, row, index)
    End Method
    

    Method getAnimatedTile:Int(animationTileIndex:Int)
        Return Self.tiledLayerP.getAnimatedTile(animationTileIndex)
    End Method
End Type

Type AllBinaryJ2METiledLayer_S
    Global jinst:AllBinaryJ2METiledLayer_S

    Function jc:AllBinaryJ2METiledLayer_S()
        If jinst = Null Then
            jinst = New AllBinaryJ2METiledLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

