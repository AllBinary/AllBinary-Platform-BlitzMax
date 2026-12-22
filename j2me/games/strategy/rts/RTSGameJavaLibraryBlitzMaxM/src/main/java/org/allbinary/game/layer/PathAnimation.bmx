' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses Animation LogUtil LinePathAnimation PathFindingLayerInterface AllBinaryGameLayerManager Exception BasicColorFactory BasicColor WaypointBehaviorBase GeographicMapCellHistory BasicArrayList GeographicMapCompositeInterface BasicGeographicMap AllBinaryTiledLayer SimpleGeographicMapCellPositionFactory GeographicMapCellPosition GPoint CanvasStrings Graphics

Type PathAnimation Extends Animation
    Field logUtil_t:LogUtil
    Field linePathAnimation_PathAnimation_t:LinePathAnimation
    Field pathFindingLayer_PathAnimation:PathFindingLayerInterface
    Field allBinaryGameLayerManagerP:AllBinaryGameLayerManager
    Field startColor_PathAnimation:BasicColor
    Field middleColor_PathAnimation:BasicColor
    Field endColor_PathAnimation:BasicColor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathAnimation()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.allBinaryGameLayerManagerP = AllBinaryGameLayerManager_S.getNullInstance()
        Self.startColor_PathAnimation = BasicColorFactory_S.getInstance().RED
        Self.middleColor_PathAnimation = BasicColorFactory_S.getInstance().BLUE
        Self.endColor_PathAnimation = BasicColorFactory_S.getInstance().GREEN
    End Method
    

    Method jinit_PathAnimation:PathAnimation(pathFindingLayer:PathFindingLayerInterface, linePathAnimation_l:LinePathAnimation)
        Self.jinit_Animation()
        Self.jfields_PathAnimation()
        Self.pathFindingLayer_PathAnimation = pathFindingLayer
        Self.linePathAnimation_PathAnimation_t = linePathAnimation_l
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Self.allBinaryGameLayerManagerP = allBinaryGameLayerManager_l
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Try
            Local waypointBehaviorBase_l:WaypointBehaviorBase = WaypointBehaviorBase(Self.pathFindingLayer_PathAnimation.getWaypointBehavior())
            If waypointBehaviorBase_l <> Null Then
                Local geographicMapCellHistory_l:GeographicMapCellHistory = waypointBehaviorBase_l.getCurrentGeographicMapCellHistory()
                Local list:BasicArrayList = geographicMapCellHistory_l.getTracked()
                Local size:Int = list.size()
                If size > 0 Then
                    Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.allBinaryGameLayerManagerP)
                    Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
                    Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                    Local geographicMapCellPosition_l:GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    Local nextPoint:GPoint
                    Local point:GPoint
                    Local start:Int = size - 2
                    If 1 Then
                        Local index:Int = 0
                        #jl1
                        While index < (size - 1)
                        If index = start Then
                            Self.setBasicColorP(Self.startColor_PathAnimation)
                            Local jhaN77332:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN77332, Self.getColor())
                        ElseIf geographicMapCellHistory_l.isVisited(geographicMapCellPosition_l) Then
                            Self.setBasicColorP(Self.endColor_PathAnimation)
                            Local jhaN77235:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN77235, Self.getColor())
                        Else
                            Self.setBasicColorP(Self.middleColor_PathAnimation)
                            Local jhaN77143:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN77143, Self.getColor())
                        End If
                        geographicMapCellPosition_l = GeographicMapCellPosition(list.get(index))
                        point = geographicMapCellPosition_l.getMidPoint()
                        geographicMapCellPosition_l = GeographicMapCellPosition(list.get(index + 1))
                        nextPoint = geographicMapCellPosition_l.getMidPoint()
                        Self.linePathAnimation_PathAnimation_t.paint(graphics_l, point, nextPoint, tiledLayer)
                            index :+ 1
                        Wend
                    End If
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.putF("Cleared Target", Self, CanvasStrings_S.getInstance().PAINT)
        End Try
    End Method
End Type

Type PathAnimation_S
    Global jinst:PathAnimation_S

    Function jc:PathAnimation_S()
        If jinst = Null Then
            jinst = New PathAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

