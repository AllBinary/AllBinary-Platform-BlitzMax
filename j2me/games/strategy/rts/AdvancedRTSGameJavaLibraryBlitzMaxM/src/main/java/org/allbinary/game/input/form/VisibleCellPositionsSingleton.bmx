' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses BuildingEventListenerInterface ScrollMapEventListenerInterface NullUtil SimpleTiledLayer LocalPlayerBuildingEventHandler ScrollMapEventHandler ForcedLogUtil EventStrings AllBinaryEventObject RTSLayerEvent Exception ScrollMapEvent CellPosition BasicArrayList Graphics

Type VisibleCellPositionsSingleton Extends JObject Implements BuildingEventListenerInterface, ScrollMapEventListenerInterface
    Field stationaryVisibleCellPositions_VisibleCellPositionsSingleton:Int[][]
    Field visibleCellPositions_VisibleCellPositionsSingleton:Int[][]
    Field currentlyVisibleCellPositions_VisibleCellPositionsSingleton:Int[][]
    Field ALL_VISIBLE_TILEDLAYER:SimpleTiledLayer
    Field simpleTiledLayer_VisibleCellPositionsSingleton_t:SimpleTiledLayer
    Field paintSimpleTiledLayer_VisibleCellPositionsSingleton:SimpleTiledLayer
    Field currentIndex_VisibleCellPositionsSingleton:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VisibleCellPositionsSingleton()
        Self.stationaryVisibleCellPositions_VisibleCellPositionsSingleton = NullUtil_S.getInstance().NULL_SHORT_ARRAY_ARRAY
        Self.visibleCellPositions_VisibleCellPositionsSingleton = NullUtil_S.getInstance().NULL_SHORT_ARRAY_ARRAY
        Self.currentlyVisibleCellPositions_VisibleCellPositionsSingleton = NullUtil_S.getInstance().NULL_SHORT_ARRAY_ARRAY
        Self.ALL_VISIBLE_TILEDLAYER = New SimpleTiledLayer.jinit_SimpleTiledLayer(0, 0, 0, 0)
        Self.simpleTiledLayer_VisibleCellPositionsSingleton_t = Self.ALL_VISIBLE_TILEDLAYER
        Self.paintSimpleTiledLayer_VisibleCellPositionsSingleton = Self.ALL_VISIBLE_TILEDLAYER
    End Method
    

    Method jinit_VisibleCellPositionsSingleton:VisibleCellPositionsSingleton()
        Self.jfields_VisibleCellPositionsSingleton()
        LocalPlayerBuildingEventHandler_S.getInstance().addListenerInterface(Self)
        ScrollMapEventHandler_S.getInstance().addListenerInterface(Self)
        Return Self
    End Method
    

    Method init(simpleTiledLayer_l:SimpleTiledLayer)
        Self.paintSimpleTiledLayer_VisibleCellPositionsSingleton = Self.ALL_VISIBLE_TILEDLAYER
        Self.currentIndex_VisibleCellPositionsSingleton = 0
        Local rows:Int = simpleTiledLayer_l.getRows()
        Local columns:Int = simpleTiledLayer_l.getColumns()
        Self.stationaryVisibleCellPositions_VisibleCellPositionsSingleton = JR.jnewArray2_Int(rows, columns)
        Self.visibleCellPositions_VisibleCellPositionsSingleton = JR.jnewArray2_Int(rows, columns)
        Self.currentlyVisibleCellPositions_VisibleCellPositionsSingleton = JR.jnewArray2_Int(rows, columns)
        Self.setSimpleTiledLayer(simpleTiledLayer_l)
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onBuildingEvent(event:RTSLayerEvent)
        Self.paintSimpleTiledLayer_VisibleCellPositionsSingleton = Self.simpleTiledLayer_VisibleCellPositionsSingleton_t
    End Method
    

    Method onMoveEvent(scrollMapEvent_l:ScrollMapEvent)
        Local jhaN71005:Int = scrollMapEvent_l.getDx(); Self.move(jhaN71005, scrollMapEvent_l.getDy())
    End Method
    

    Method addStationaryCellPositions(list:BasicArrayList)
        If 1 Then
            Local index:Int = list.size() - 1
            #jl1
            While index >= 0
            Local cellPosition_l:CellPosition = CellPosition(list.get(index))
            JR.ptrI(Int[](JR.agetO(Self.stationaryVisibleCellPositions_VisibleCellPositionsSingleton, cellPosition_l.getRow())), cellPosition_l.getColumn())[0] :+ 1
                index :- 1
            Wend
        End If
    End Method
    

    Method removeStationaryCellPositions(list:BasicArrayList)
        If 1 Then
            Local index:Int = list.size() - 1
            #jl2
            While index >= 0
            Local cellPosition_l:CellPosition = CellPosition(list.get(index))
            JR.ptrI(Int[](JR.agetO(Self.stationaryVisibleCellPositions_VisibleCellPositionsSingleton, cellPosition_l.getRow())), cellPosition_l.getColumn())[0] :- 1
                index :- 1
            Wend
        End If
    End Method
    

    Method update()
        If Self.currentIndex_VisibleCellPositionsSingleton = 0 Then
            Local temp:Int[][] = Self.currentlyVisibleCellPositions_VisibleCellPositionsSingleton
            Self.currentlyVisibleCellPositions_VisibleCellPositionsSingleton = Self.visibleCellPositions_VisibleCellPositionsSingleton
            Self.visibleCellPositions_VisibleCellPositionsSingleton = temp
            If 1 Then
                Local index:Int = Self.visibleCellPositions_VisibleCellPositionsSingleton.Length - 1
                #jl3
                While index >= 0
                If 1 Then
                    Local index2:Int = Self.visibleCellPositions_VisibleCellPositionsSingleton[0].Length - 1
                    #jl4
                    While index2 >= 0
                    Self.visibleCellPositions_VisibleCellPositionsSingleton[index][index2] = Self.stationaryVisibleCellPositions_VisibleCellPositionsSingleton[index][index2]
                        index2 :- 1
                    Wend
                End If
                    index :- 1
                Wend
            End If
        End If
        Self.currentIndex_VisibleCellPositionsSingleton :+ 1
        If Self.currentIndex_VisibleCellPositionsSingleton > 10 Then
            Self.currentIndex_VisibleCellPositionsSingleton = 0
        End If
    End Method
    

    Method shouldProcess:Int()
        If Self.currentIndex_VisibleCellPositionsSingleton = 0 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method addCellPositions(list:BasicArrayList)
        If 1 Then
            Local index:Int = list.size() - 1
            #jl5
            While index >= 0
            Local cellPosition_l:CellPosition = CellPosition(list.get(index))
            JR.ptrI(Int[](JR.agetO(Self.visibleCellPositions_VisibleCellPositionsSingleton, cellPosition_l.getRow())), cellPosition_l.getColumn())[0] :+ 1
                index :- 1
            Wend
        End If
    End Method
    

    Method isVisible:Int(cellPosition_l:CellPosition)
        If JR.ptrI(Int[](JR.agetO(Self.visibleCellPositions_VisibleCellPositionsSingleton, cellPosition_l.getRow())), cellPosition_l.getColumn())[0] > 0 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method move(dx:Int, dy:Int)
        Self.getSimpleTiledLayer().moveDXY(dx, dy)
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.paintSimpleTiledLayer_VisibleCellPositionsSingleton.paint_a2(graphics_l, Self.currentlyVisibleCellPositions_VisibleCellPositionsSingleton)
    End Method
    

    Method setSimpleTiledLayer(simpleTiledLayer_l:SimpleTiledLayer)
        Self.simpleTiledLayer_VisibleCellPositionsSingleton_t = simpleTiledLayer_l
    End Method
    

    Method getSimpleTiledLayer:SimpleTiledLayer()
        Return Self.simpleTiledLayer_VisibleCellPositionsSingleton_t
    End Method
End Type

Type VisibleCellPositionsSingleton_S
    Global jinst:VisibleCellPositionsSingleton_S
    Field instance:VisibleCellPositionsSingleton

    Function jc:VisibleCellPositionsSingleton_S()
        If jinst = Null Then
            jinst = New VisibleCellPositionsSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New VisibleCellPositionsSingleton.jinit_VisibleCellPositionsSingleton()
    End Method
    

    Function getInstance:VisibleCellPositionsSingleton()
        Return VisibleCellPositionsSingleton_S.jc().instance
    End Function
End Type

