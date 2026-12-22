' Generated Code Do Not Modify
' package org.allbinary.game.layer.geographic.map
' juses AllBinaryLayer GeographicMapCellPositionEventListenerInterface AllBinaryTiledLayer BasicGeographicMapCellPositionFactory BasicArrayList CircleFilledAnimation StringUtil Rectangle PointFactory BasicColorFactory BasicArrayListD GeographicMapCellPositionEventHandler BasicGeographicMap ViewPositionBase Exception ForcedLogUtil EventStrings AllBinaryEventObject ColorCompositeInterface GeographicMapCellPositionEvent GeographicMapCellPosition GPoint BasicColor Graphics

Type MiniMapLayer Extends AllBinaryLayer Implements GeographicMapCellPositionEventListenerInterface
    Field allBinaryTiledLayer_t:AllBinaryTiledLayer
    Field geographicMapCellPositionFactory_MiniMapLayer:BasicGeographicMapCellPositionFactory
    Field list_MiniMapLayer_t:BasicArrayList
    Field basicColorList_MiniMapLayer:BasicArrayList
    Field positionList_MiniMapLayer:BasicArrayList
    Field animationInterface_MiniMapLayer:CircleFilledAnimation
    

    Method jinit_MiniMapLayer:MiniMapLayer(geographicMapInterface:BasicGeographicMap, viewPosition:ViewPositionBase)
        Self.jinit_AllBinaryLayer(StringUtil_S.getInstance().EMPTY_STRING, New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().createXY(0, viewPosition.getY()), geographicMapInterface.getAllBinaryTiledLayer().getWidth(), geographicMapInterface.getAllBinaryTiledLayer().getHeight()), viewPosition)
        Self.allBinaryTiledLayer_t = geographicMapInterface.getAllBinaryTiledLayer()
        Self.geographicMapCellPositionFactory_MiniMapLayer = geographicMapInterface.getGeographicMapCellPositionFactory()
        Local jhaN72888:Int = Self.allBinaryTiledLayer_t.getCellWidth(); Local jhaN72907:Int = Self.allBinaryTiledLayer_t.getCellHeight(); Self.animationInterface_MiniMapLayer = New CircleFilledAnimation.jinit_CircleFilledAnimation(jhaN72888, jhaN72907, BasicColorFactory_S.getInstance().WHITE)
        Self.list_MiniMapLayer_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.basicColorList_MiniMapLayer = New BasicArrayListD.jinit_BasicArrayListD()
        Self.positionList_MiniMapLayer = New BasicArrayListD.jinit_BasicArrayListD()
        GeographicMapCellPositionEventHandler_S.getInstance().addListener(Self)
        Self.init()
        Return Self
    End Method
    

    Method init()
        Self.allBinaryTiledLayer_t.setPosition(Self.x, Self.y, Self.z)
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onRemoveGeographicMapCellPositionEvent(geographicMapCellPositionEvent_l:GeographicMapCellPositionEvent)
        Local colorCompositeInterface_l:ColorCompositeInterface = ColorCompositeInterface(geographicMapCellPositionEvent_l.getSource())
        Local index:Int = Self.list_MiniMapLayer_t.indexOf(colorCompositeInterface_l)
        If index >= 0 Then
            Self.list_MiniMapLayer_t.removeAt(index)
            Self.basicColorList_MiniMapLayer.removeAt(index)
            Self.positionList_MiniMapLayer.removeAt(index)
        End If
    End Method
    

    Method onGeographicMapCellPositionEvent(geographicMapCellPositionEvent_l:GeographicMapCellPositionEvent)
        Local colorCompositeInterface_l:ColorCompositeInterface = ColorCompositeInterface(geographicMapCellPositionEvent_l.getSource())
        Local layerIndex:Int = -1
        Local size:Int = Self.list_MiniMapLayer_t.size()
        Local nextColorCompositeInterface:ColorCompositeInterface
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            nextColorCompositeInterface = ColorCompositeInterface(Self.list_MiniMapLayer_t.get(index))
            If nextColorCompositeInterface = colorCompositeInterface_l Then
                layerIndex = index
                Exit jl1
            End If
                index :+ 1
            Wend
        End If
        Local geographicMapCellPosition_l:GeographicMapCellPosition = Self.geographicMapCellPositionFactory_MiniMapLayer.getInstance(geographicMapCellPositionEvent_l.getGeographicMapCellPosition())
        Local point:GPoint = geographicMapCellPosition_l.getPoint()
        If layerIndex = -1 Then
            Self.list_MiniMapLayer_t.add(colorCompositeInterface_l)
            Local basicColor_l:BasicColor = colorCompositeInterface_l.getBasicColorP()
            Self.basicColorList_MiniMapLayer.add(basicColor_l)
            Self.positionList_MiniMapLayer.add(point)
            layerIndex = Self.basicColorList_MiniMapLayer.size() - 1
        Else
            Self.positionList_MiniMapLayer.set(layerIndex, point)
        End If
    End Method
    

    Method paintDots(graphics_l:Graphics)
        Local localPositionList:BasicArrayList = Self.positionList_MiniMapLayer
        Local localBasicColorList:BasicArrayList = Self.basicColorList_MiniMapLayer
        Local length:Int = localPositionList.size()
        Local point:GPoint
        Local basicColor_l:BasicColor
        If 1 Then
            Local index:Int = length
            #jl2
            While JR.preAddI(index, -1) >= 0
            point = GPoint(localPositionList.get(index))
            basicColor_l = jcast_MiniMapLayer_basiccolor(localBasicColorList.get(index))
            graphics_l.setColor(basicColor_l.intValue())
            Self.animationInterface_MiniMapLayer.setBasicColorP(basicColor_l)
            Self.animationInterface_MiniMapLayer.paintXY(graphics_l, point.getX() + Self.x, point.getY() + Self.y)
            Wend
        End If
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.allBinaryTiledLayer_t.paint(graphics_l)
        Self.paintDots(graphics_l)
    End Method
End Type

Type MiniMapLayer_S
    Global jinst:MiniMapLayer_S

    Function jc:MiniMapLayer_S()
        If jinst = Null Then
            jinst = New MiniMapLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_MiniMapLayer_basiccolor:BasicColor(o:Object)
    Return BasicColor(o)
End Function

