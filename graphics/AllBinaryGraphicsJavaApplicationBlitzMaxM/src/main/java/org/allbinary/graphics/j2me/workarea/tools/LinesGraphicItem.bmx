' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses GraphicItemInterface LogUtil CommonStrings GameInputStrings DefaultMutableTreeNode BasicArrayList GPoint Color BasicColorFactory Points Exception DomHelper Node PointsDomUtil BasicArrayListD PointFactory StatusFactory BasicGraphicsPipeline JMath MutableTreeNode PositionStrings JInteger NodeList Graphics2D BasicStroke PointsUtil Graphics JDouble IntegerDimension CanvasDom MouseEvent KeyEvent

Type LinesGraphicItem Extends JObject Implements GraphicItemInterface
    Field logUtil_t:LogUtil
    Field commonStrings_LinesGraphicItem_t:CommonStrings
    Field gameInputStrings_LinesGraphicItem_t:GameInputStrings
    Field treeNode_LinesGraphicItem:DefaultMutableTreeNode
    Field pointTreeNodeVector_LinesGraphicItem:BasicArrayList
    Field currentMousePoint_LinesGraphicItem:GPoint
    Field fulcrumPoint_LinesGraphicItem:GPoint
    Field active_LinesGraphicItem:Int
    Field theta_LinesGraphicItem:Double
    Field color_LinesGraphicItem_t:Color
    Field points_LinesGraphicItem_t:Points

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LinesGraphicItem()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_LinesGraphicItem_t = CommonStrings_S.getInstance()
        Self.gameInputStrings_LinesGraphicItem_t = GameInputStrings_S.getInstance()
        Self.active_LinesGraphicItem = False
        Self.theta_LinesGraphicItem = 0.0:Double
        Self.color_LinesGraphicItem_t = New Color.jinit_Color(BasicColorFactory_S.getInstance().WHITE.intValue())
    End Method
    

    Method jinit_LinesGraphicItem:LinesGraphicItem()
        Self.jfields_LinesGraphicItem()
        Self.points_LinesGraphicItem_t = New Points.jinit_Points()
        Try
            Self.init()
            Self.active_LinesGraphicItem = True
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_LinesGraphicItem_t.EXCEPTION, Self, Self.commonStrings_LinesGraphicItem_t.CONSTRUCTOR, e)
        End Try
        Return Self
    End Method
    

    Method jinit_LinesGraphicItem:LinesGraphicItem(linesNode:Node)
        Self.jfields_LinesGraphicItem()
        Self.points_LinesGraphicItem_t = New Points.jinit_Points()
        Self.init()
        Self.active_LinesGraphicItem = False
        Local lineNodes:BasicArrayList = DomHelper_S.getInstance().getWithoutTextNodes(linesNode.getChildNodes())
        Local numberOfLines:Int = lineNodes.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < numberOfLines
            Local lineNode:Node = Node(lineNodes.get(index))
            Local pointNodes:BasicArrayList = DomHelper_S.getInstance().getWithoutTextNodes(lineNode.getChildNodes())
            Local pointOneNode:Node = DomHelper_S.getInstance().searchNodeList(PointsDomUtil_S.getInstance().POINTONE, pointNodes)
            Self.addPoint(pointOneNode.getChildNodes())
            If index = (numberOfLines - 1) Then
                Local pointTwoNode:Node = DomHelper_S.getInstance().searchNodeList(PointsDomUtil_S.getInstance().POINTTWO, pointNodes)
                Self.addPoint(pointTwoNode.getChildNodes())
            End If
                index :+ 1
            Wend
        End If
        If numberOfLines = 0 Then
            Throw New Exception.jinit_Exception("Lines node does not contain a line")
        End If
        Return Self
    End Method
    

    Method init()
        Self.treeNode_LinesGraphicItem = New DefaultMutableTreeNode.jinit_DefaultMutableTreeNode(PointsDomUtil_S.getInstance().LINES + String(LinesGraphicItem_S.jc().item))
        LinesGraphicItem_S.jc().item :+ 1
        Self.points_LinesGraphicItem_t.init()
        Self.pointTreeNodeVector_LinesGraphicItem = New BasicArrayListD.jinit_BasicArrayListD()
        Self.fulcrumPoint_LinesGraphicItem = PointFactory_S.getInstance().createXY(0, 0)
    End Method
    

    Method translate(x:Int, y:Int)
        StatusFactory_S.getInstance().setStatus("Translating: " + JR.str(Self.points_LinesGraphicItem_t.getPoints()))
        Local basicGraphicsPipeline_l:BasicGraphicsPipeline = New BasicGraphicsPipeline.jinit_BasicGraphicsPipeline(Self.points_LinesGraphicItem_t.getPoints())
        basicGraphicsPipeline_l.translate(x, y)
        Self.points_LinesGraphicItem_t = New Points.jinit_Points()
        Self.points_LinesGraphicItem_t.addPoints(basicGraphicsPipeline_l.getMatrix())
    End Method
    

    Method setRotate(theta:Double)
        #jl2
        While theta > (2.0:Double * JMath_S.jc().PI_)
            theta :- 2.0:Double * JMath_S.jc().PI_
        Wend
        #jl3
        While theta < 0.0:Double
            theta :+ 2.0:Double * JMath_S.jc().PI_
        Wend
        Self.theta_LinesGraphicItem = theta
    End Method
    

    Method addRotate(theta:Double)
        Self.setRotate(Self.theta_LinesGraphicItem + theta)
    End Method
    

    Method setAngle(angle:Double)
        Self.setRotate(JMath_S.toRadians(angle))
    End Method
    

    Method addAngle(angle:Double)
        Self.setRotate(Self.theta_LinesGraphicItem + JMath_S.toRadians(angle))
    End Method
    

    Method getTreeNode:MutableTreeNode()
        Return MutableTreeNode(Self.treeNode_LinesGraphicItem)
    End Method
    

    Method getName:String()
        Return LinesGraphicItem_S.jc().NAME
    End Method
    

    Method addPoint(pointNodes:NodeList)
        Local list:BasicArrayList = DomHelper_S.getInstance().getWithoutTextNodes(pointNodes)
        Local xNode:Node = DomHelper_S.getInstance().searchNodeList(PositionStrings_S.getInstance().X, list)
        Local xTextNode:Node = xNode.getFirstChild()
        Local xInteger:JInteger = New JInteger.jinit_JInteger(xTextNode.getNodeValue())
        Local yNode:Node = DomHelper_S.getInstance().searchNodeList(PositionStrings_S.getInstance().Y, list)
        Local yTextNode:Node = yNode.getFirstChild()
        Local yInteger:JInteger = New JInteger.jinit_JInteger(yTextNode.getNodeValue())
        Local point:GPoint = PointFactory_S.getInstance().createXY(xInteger.intValue(), yInteger.intValue())
        Self.addPoint(point)
    End Method
    

    Method addPoint(point:GPoint)
        Self.points_LinesGraphicItem_t.getPoints().add(point)
        Self.logUtil_t.putF(point.toString(), Self, "addPoint")
        Self.pointTreeNodeVector_LinesGraphicItem.add(New DefaultMutableTreeNode.jinit_DefaultMutableTreeNode(point.toString()))
        Self.treeNode_LinesGraphicItem.add(DefaultMutableTreeNode(Self.pointTreeNodeVector_LinesGraphicItem.get(Self.pointTreeNodeVector_LinesGraphicItem.size() - 1)))
    End Method
    

    Method removePoint:GPoint()
        Local point:GPoint = Null
        If Self.points_LinesGraphicItem_t.getSize() > 0 Then
            Local lastPoint:Int = Self.points_LinesGraphicItem_t.getSize() - 1
            point = GPoint(Self.points_LinesGraphicItem_t.getPoints().removeAt(lastPoint))
            Local index:Int = Self.pointTreeNodeVector_LinesGraphicItem.size() - 1
            If index > 0 Then
                Self.treeNode_LinesGraphicItem.remove(DefaultMutableTreeNode(Self.pointTreeNodeVector_LinesGraphicItem.get(index)))
                Self.pointTreeNodeVector_LinesGraphicItem.remove(index)
            End If
        End If
        Return point
    End Method
    

    Method isActive:Int()
        Return Self.active_LinesGraphicItem
    End Method
    

    Method deactivate()
        Self.active_LinesGraphicItem = False
    End Method
    

    Method activate()
        Self.active_LinesGraphicItem = True
    End Method
    

    Method duplicatePoints(list:BasicArrayList)
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            Local point:GPoint = GPoint(list.get(index))
            If point <> Null Then
                Self.points_LinesGraphicItem_t.getPoints().add(PointFactory_S.getInstance().createXY(point.getX(), point.getY()))
                Self.pointTreeNodeVector_LinesGraphicItem.add(New DefaultMutableTreeNode.jinit_DefaultMutableTreeNode(point.toString()))
                Self.treeNode_LinesGraphicItem.add(DefaultMutableTreeNode(Self.pointTreeNodeVector_LinesGraphicItem.get(Self.pointTreeNodeVector_LinesGraphicItem.size() - 1)))
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method duplicate:GraphicItemInterface()
        Local linesGraphicItem_l:LinesGraphicItem = New LinesGraphicItem.jinit_LinesGraphicItem()
        linesGraphicItem_l.duplicatePoints(Self.points_LinesGraphicItem_t.getPoints())
        linesGraphicItem_l.deactivate()
        Return linesGraphicItem_l
    End Method
    

    Method getAngle:Double()
        Return JMath_S.toDegrees(Self.theta_LinesGraphicItem)
    End Method
    

    Method setFulcrumPoint(point:GPoint)
        Self.fulcrumPoint_LinesGraphicItem = point
    End Method
    

    Method paint(g:Graphics, canvasAngle:JDouble, dimension:IntegerDimension, x:Int, y:Int)
        Try
            Local graphics_l:Graphics2D = Graphics2D(g)
            graphics_l.setColor(Self.getColor())
            graphics_l.setStroke(New BasicStroke.jinit_BasicStroke(x))
            If Self.isActive() And (Self.currentMousePoint_LinesGraphicItem <> Null) Then
                Self.points_LinesGraphicItem_t.getPoints().add(Self.currentMousePoint_LinesGraphicItem)
            End If
            Local tempPointVector:BasicArrayList = PointsUtil_S.getInstance().doTransforms(Self.points_LinesGraphicItem_t.getPoints(), canvasAngle, PointFactory_S.getInstance().createXY(dimension.getWidth(), dimension.getHeight()))
            If Self.isActive() And (Self.currentMousePoint_LinesGraphicItem <> Null) Then
                Self.currentMousePoint_LinesGraphicItem = GPoint(Self.points_LinesGraphicItem_t.getPoints().removeAt(Self.points_LinesGraphicItem_t.getSize() - 1))
            End If
            Local size:Int = tempPointVector.size()
            Local firstPoint:GPoint = Null
            If size > 0 Then
                firstPoint = GPoint(tempPointVector.get(0))
            End If
            If 1 Then
                Local index:Int = 1
                #jl5
                While index < size
                Local secondPoint:GPoint = GPoint(tempPointVector.get(index))
                graphics_l.drawLine((firstPoint.getX() * x) - (x / 4), (firstPoint.getY() * y) - (y / 4), (secondPoint.getX() * x) - (x / 4), (secondPoint.getY() * y) - (y / 4))
                firstPoint = secondPoint
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_LinesGraphicItem_t.EXCEPTION, Self, "mouseMoved", e)
        End Try
    End Method
    

    Method toDom:Node(canvasDom_l:CanvasDom)
        Return PointsDomUtil_S.getInstance().toDom(canvasDom_l, Self.points_LinesGraphicItem_t.getPoints())
    End Method
    

    Method isValid:Int()
        Return Self.points_LinesGraphicItem_t.isValid()
    End Method
    

    Method getPointsInterface:Points()
        Return Self.points_LinesGraphicItem_t
    End Method
    

    Method setPointsInterface(points_l:Points)
        Self.points_LinesGraphicItem_t = points_l
    End Method
    

    Method getColor:Color()
        Return Self.color_LinesGraphicItem_t
    End Method
    

    Method setColor(color_l:Color)
        Self.color_LinesGraphicItem_t = color_l
    End Method
    

    Method mouseClicked(mouseEvent_l:MouseEvent, x:Int, y:Int)
        Try
            Local mousePoint:GPoint = PointFactory_S.getInstance().createXY(mouseEvent_l.getPoint().x, mouseEvent_l.getPoint().y)
            If (mouseEvent_l.getModifiers() & mouseEvent_l.BUTTON1_MASK) = mouseEvent_l.BUTTON1_MASK Then
                Local point:GPoint = PointFactory_S.getInstance().createXY(mousePoint.getX() / x, mousePoint.getY() / y)
                StatusFactory_S.getInstance().setStatus("Line Point Added: " + point.toString())
                Self.addPoint(point)
            ElseIf (mouseEvent_l.getModifiers() & mouseEvent_l.BUTTON3_MASK) = mouseEvent_l.BUTTON3_MASK Then
                StatusFactory_S.getInstance().setStatus("Line Point Removed")
                Self.removePoint()
            End If
            Self.currentMousePoint_LinesGraphicItem = mousePoint
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_LinesGraphicItem_t.EXCEPTION, Self, "mouseMoved", e)
        End Try
    End Method
    

    Method mouseEntered(mouseEvent_l:MouseEvent)
    End Method
    

    Method mouseExited(mouseEvent_l:MouseEvent)
    End Method
    

    Method mousePressed(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
    End Method
    

    Method mouseReleased(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
    End Method
    

    Method mouseDragged(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
    End Method
    

    Method mouseMoved(mouseEvent_l:MouseEvent, x:Int, y:Int)
        Try
            Local mousePoint:GPoint = PointFactory_S.getInstance().createXY(mouseEvent_l.getPoint().x, mouseEvent_l.getPoint().y)
            Local point:GPoint = PointFactory_S.getInstance().createXY(mousePoint.getX() / x, mousePoint.getY() / y)
            Self.currentMousePoint_LinesGraphicItem = point
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_LinesGraphicItem_t.EXCEPTION, Self, "mouseMoved", e)
        End Try
    End Method
    

    Method keyPressed(keyEvent_l:KeyEvent)
        Try
            Local keyCode:Int = keyEvent_l.getKeyCode()
            If keyCode = keyEvent_l.VK_ESCAPE Then
                StatusFactory_S.getInstance().setStatus("Deactivated")
                Self.deactivate()
            ElseIf keyCode = keyEvent_l.VK_UP Then
                Self.translate(0, -1)
            ElseIf keyCode = keyEvent_l.VK_DOWN Then
                Self.translate(0, 1)
            ElseIf keyCode = keyEvent_l.VK_LEFT Then
                Self.translate(-1, 0)
            ElseIf keyCode = keyEvent_l.VK_RIGHT Then
                Self.translate(1, 0)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_LinesGraphicItem_t.EXCEPTION, Self, Self.gameInputStrings_LinesGraphicItem_t.KEY_PRESSED, e)
        End Try
    End Method
    

    Method keyReleased(keyEvent_l:KeyEvent)
    End Method
    

    Method keyTyped(keyEvent_l:KeyEvent)
    End Method
End Type

Type LinesGraphicItem_S
    Global jinst:LinesGraphicItem_S
    Field RECT:String
    Field ARC:String
    Field STRING__t:String
    Field CHAR:String
    Field IMAGE:String
    Field item:Int
    Field NAME:String

    Function jc:LinesGraphicItem_S()
        If jinst = Null Then
            jinst = New LinesGraphicItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.RECT = "rect"
        Self.ARC = "arc"
        Self.STRING__t = "string"
        Self.CHAR = "char"
        Self.IMAGE = "image"
        Self.item = 0
        Self.NAME = "Line Tool"
    End Method
    

    Function getStaticName:String()
        Return LinesGraphicItem_S.jc().NAME
    End Function
End Type

