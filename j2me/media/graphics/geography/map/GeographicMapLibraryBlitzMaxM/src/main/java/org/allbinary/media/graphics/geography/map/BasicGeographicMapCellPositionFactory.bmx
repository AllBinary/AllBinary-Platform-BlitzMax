' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses LogUtil GeographicMapCellPosition BasicGeographicMap GeographicMapCellPositionFactoryInterface AllBinaryTiledLayer Exception CommonSeps StringMaker GeographicMapCellPositionFactoryInitVisitorInterface

Type BasicGeographicMapCellPositionFactory Extends JObject
    Field logUtil_t:LogUtil
    Field geographicMapCellPositionArray:GeographicMapCellPosition[][]
    Field geographicMapInterface:BasicGeographicMap
    Field geographicMapCellPositionFactoryInterface_t:GeographicMapCellPositionFactoryInterface
    Field columns_BasicGeographicMapCellPositionFactory:Int
    Field rows_BasicGeographicMapCellPositionFactory:Int
    Field tiledLayer_BasicGeographicMapCellPositionFactory:AllBinaryTiledLayer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGeographicMapCellPositionFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicGeographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory(geographicMapInterface:BasicGeographicMap)
        Self.jfields_BasicGeographicMapCellPositionFactory()
        Self.geographicMapInterface = geographicMapInterface
        Self.geographicMapCellPositionFactoryInterface_t = Self.geographicMapInterface.getGeographicMapCellPositionFactoryInterface()
        Self.tiledLayer_BasicGeographicMapCellPositionFactory = Self.geographicMapInterface.getAllBinaryTiledLayer()
        Self.columns_BasicGeographicMapCellPositionFactory = Self.tiledLayer_BasicGeographicMapCellPositionFactory.getColumns()
        Self.rows_BasicGeographicMapCellPositionFactory = Self.tiledLayer_BasicGeographicMapCellPositionFactory.getRows()
        Self.geographicMapCellPositionArray = BasicGeographicMapCellPositionFactory_S.jnewArray2_GeographicMapCellPosition(Self.rows_BasicGeographicMapCellPositionFactory, Self.columns_BasicGeographicMapCellPositionFactory)
        Self.init()
        Return Self
    End Method
    

    Method init()
        Local tiledLayer:AllBinaryTiledLayer = Self.tiledLayer_BasicGeographicMapCellPositionFactory
        Local columns:Int = Self.getColumns()
        Local rows:Int = Self.getRows()
        Local width:Int = tiledLayer.getCellWidth()
        Local height:Int = tiledLayer.getCellHeight()
        If 1 Then
            Local column:Int = 0
            #jl1
            While column < columns
            If 1 Then
                Local row:Int = 0
                #jl2
                While row < rows
                Self.createInstance(column, row, width, height)
                    row :+ 1
                Wend
            End If
                column :+ 1
            Wend
        End If
    End Method
    

    Method visit(geographicMapCelPositionFactoryInitVisitorInterface:GeographicMapCellPositionFactoryInitVisitorInterface)
        Local tiledLayer:AllBinaryTiledLayer = Self.tiledLayer_BasicGeographicMapCellPositionFactory
        Local columns:Int = Self.getColumns()
        Local rows:Int = Self.getRows()
        Try
            Local cellPosition:GeographicMapCellPosition
            If 1 Then
                Local column:Int = 0
                #jl3
                While column < columns
                If 1 Then
                    Local row:Int = 0
                    #jl4
                    While row < rows
                    cellPosition = Self.getAt(column, row)
                    geographicMapCelPositionFactoryInitVisitorInterface.visit(tiledLayer, cellPosition)
                        row :+ 1
                    Wend
                End If
                    column :+ 1
                Wend
            End If
        Catch e:Exception
            Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
            Self.logUtil_t.put(New StringMaker.jinit_StringMaker().append(commonSeps_l.BRACKET_OPEN).appendint(rows).append(commonSeps_l.BRACKET_CLOSE).append(commonSeps_l.BRACKET_OPEN).appendint(columns).append(commonSeps_l.BRACKET_CLOSE).toString(), Self, "visit", e)
            Throw e
        End Try
    End Method
    

    Method getAt:GeographicMapCellPosition(i_column:Int, i_row:Int)
        Return Self.geographicMapCellPositionArray[i_row][i_column]
    End Method
    

    Method getInstance:GeographicMapCellPosition(anotherMapGeographicMapCellPosition:GeographicMapCellPosition)
        Local jhaN71838:Int = anotherMapGeographicMapCellPosition.getColumn(); Return Self.getAt(jhaN71838, anotherMapGeographicMapCellPosition.getRow())
    End Method
    

    Method createInstance:GeographicMapCellPosition(i_column:Int, i_row:Int, width:Int, height:Int)
        Local cellPositionCanBeNull:Object = Self.geographicMapCellPositionArray[i_row][i_column]
        If cellPositionCanBeNull = Null Then
            cellPositionCanBeNull = Self.geographicMapCellPositionFactoryInterface_t.getInstance(Self.geographicMapInterface, i_column, i_row, Self.columns_BasicGeographicMapCellPositionFactory, Self.rows_BasicGeographicMapCellPositionFactory, width, height)
            Self.geographicMapCellPositionArray[i_row][i_column] = GeographicMapCellPosition(cellPositionCanBeNull)
        End If
        Return GeographicMapCellPosition(cellPositionCanBeNull)
    End Method
    

    Method getColumns:Int()
        Return Self.columns_BasicGeographicMapCellPositionFactory
    End Method
    

    Method getRows:Int()
        Return Self.rows_BasicGeographicMapCellPositionFactory
    End Method
End Type

Type BasicGeographicMapCellPositionFactory_S
    Global jinst:BasicGeographicMapCellPositionFactory_S

    Function jc:BasicGeographicMapCellPositionFactory_S()
        If jinst = Null Then
            jinst = New BasicGeographicMapCellPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method

    Function jnewArray2_GeographicMapCellPosition:GeographicMapCellPosition[][](a:Int, b:Int)
        Local result:GeographicMapCellPosition[][] = New GeographicMapCellPosition[][a]
        For Local i:Int = 0 Until a
            result[i] = New GeographicMapCellPosition[b]
        Next
        Return result
    End Function
End Type

