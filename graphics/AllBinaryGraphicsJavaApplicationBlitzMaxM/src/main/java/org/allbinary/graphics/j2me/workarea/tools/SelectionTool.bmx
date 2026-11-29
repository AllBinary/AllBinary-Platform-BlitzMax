' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses GraphicItemInterface LogUtil CommonStrings CanvasJPanel Color MutableTreeNode Points GPoint Exception JMath HashMap LinesGraphicItem RectangleCollisionPointUtil BasicColorFactory Graphics JDouble IntegerDimension Node CanvasDom PointFactory MouseEvent MouseStrings KeyEvent

Type SelectionTool Extends JObject Implements GraphicItemInterface
    Field logUtil_t:LogUtil
    Field commonStrings_SelectionTool_t:CommonStrings
    Field canvasJPanel_SelectionTool_t:CanvasJPanel
    Field active_SelectionTool:Int
    Field controlIdDown_SelectionTool:Int
    Field rectColor_SelectionTool:Color
    Field startPoint_SelectionTool:GPoint
    Field endPoint_SelectionTool:GPoint

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SelectionTool()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_SelectionTool_t = CommonStrings_S.getInstance()
        Self.active_SelectionTool = True
        Self.rectColor_SelectionTool = New Color.jinit_Color(BasicColorFactory_S.getInstance().RED.intValue())
        Self.startPoint_SelectionTool = PointFactory_S.getInstance().ZERO_ZERO
        Self.endPoint_SelectionTool = Self.startPoint_SelectionTool
    End Method
    

    Method jinit_SelectionTool:SelectionTool(canvasJPanel_l:CanvasJPanel)
        Self.jfields_SelectionTool()
        Self.canvasJPanel_SelectionTool_t = canvasJPanel_l
        Return Self
    End Method
    

    Method setColor(color_l:Color)
    End Method
    

    Method getTreeNode:MutableTreeNode()
        Return Null
    End Method
    

    Method getPointsInterface:Points()
        Return Null
    End Method
    

    Method setPointsInterface(points_l:Points)
    End Method
    

    Method isValid:Int()
        Return True
    End Method
    

    Method isActive:Int()
        Return Self.active_SelectionTool
    End Method
    

    Method deactivate()
    End Method
    

    Method activate()
    End Method
    

    Method setFulcrumPoint(point:GPoint)
    End Method
    

    Method translate(x:Int, y:Int)
    End Method
    

    Method setRotate(theta:Double)
    End Method
    

    Method addRotate(theta:Double)
    End Method
    

    Method setAngle(angle:Double)
    End Method
    

    Method addAngle(angle:Double)
    End Method
    

    Method getAngle:Double()
        Return 0.0:Double
    End Method
    

    Method makeSelection()
        Local xRect:Int = Self.getXRect()
        Local xRect2:Int = JMath_S.abs(Self.endPoint_SelectionTool.getX() - Self.startPoint_SelectionTool.getX()) + xRect
        Local yRect:Int = Self.getYRect()
        Local yRect2:Int = JMath_S.abs(Self.endPoint_SelectionTool.getY() - Self.startPoint_SelectionTool.getY()) + yRect
        Local hashMap_l:HashMap = Self.canvasJPanel_SelectionTool_t.getGraphicItemHashMap()
        Local graphicItemArray:Object[] = hashMap_l.keySet().toArray()
        Local size:Int = graphicItemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local item:GraphicItemInterface = GraphicItemInterface(hashMap_l.get(graphicItemArray[index]))
            If item.getName() = LinesGraphicItem_S.getStaticName() Then
                If RectangleCollisionPointUtil_S.allPointsInsideCell(xRect, yRect, xRect2, yRect2, item.getPointsInterface().getPoints(), Self.canvasJPanel_SelectionTool_t.getXPixelsPerWorkAreaPixel(), Self.canvasJPanel_SelectionTool_t.getYPixelsPerWorkAreaPixel()) Then
                    item.setColor(Color_S.jc().YELLOW)
                    item.activate()
                ElseIf (Not Self.controlIdDown_SelectionTool) Then
                    item.setColor(Color_S.jc().WHITE)
                    item.deactivate()
                End If
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method getXRect:Int()
        Local xDiff:Int = Self.endPoint_SelectionTool.getX() - Self.startPoint_SelectionTool.getX()
        Local xRect:Int = Self.startPoint_SelectionTool.getX()
        If xDiff < 0 Then
            xRect = Self.endPoint_SelectionTool.getX()
        End If
        Return xRect
    End Method
    

    Method getYRect:Int()
        Local yDiff:Int = Self.endPoint_SelectionTool.getY() - Self.startPoint_SelectionTool.getY()
        Local yRect:Int = Self.startPoint_SelectionTool.getY()
        If yDiff < 0 Then
            yRect = Self.endPoint_SelectionTool.getY()
        End If
        Return yRect
    End Method
    

    Method paint(g:Graphics, canvasAngle:JDouble, dimension:IntegerDimension, x:Int, y:Int)
        g.setColor(Self.rectColor_SelectionTool)
        Local xRect:Int = Self.getXRect()
        Local width:Int = JMath_S.abs(Self.endPoint_SelectionTool.getX() - Self.startPoint_SelectionTool.getX())
        Local yRect:Int = Self.getYRect()
        Local height:Int = JMath_S.abs(Self.endPoint_SelectionTool.getY() - Self.startPoint_SelectionTool.getY())
        g.drawRect(xRect, yRect, width, height)
    End Method
    

    Method toDom:Node(canvasDom_l:CanvasDom)
        Return Null
    End Method
    

    Method removePoint:GPoint()
        Return Null
    End Method
    

    Method addPoint(point:GPoint)
    End Method
    

    Method getName:String()
        Return SelectionTool_S.jc().NAME
    End Method
    

    Method mouseClicked(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
    End Method
    

    Method mouseMoved(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
    End Method
    

    Method mouseEntered(mouseEvent_l:MouseEvent)
    End Method
    

    Method mouseExited(mouseEvent_l:MouseEvent)
    End Method
    

    Method mousePressed(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
        Self.logUtil_t.putF(Self.commonStrings_SelectionTool_t.START, Self, MouseStrings_S.getInstance().MOUSE_PRESSED)
        Self.startPoint_SelectionTool = PointFactory_S.getInstance().createXY(mouseEvent_l.getX(), mouseEvent_l.getY())
        Self.endPoint_SelectionTool = Self.startPoint_SelectionTool
    End Method
    

    Method mouseReleased(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
        Self.logUtil_t.putF(Self.commonStrings_SelectionTool_t.START, Self, MouseStrings_S.getInstance().MOUSE_RELEASED)
        Self.endPoint_SelectionTool = PointFactory_S.getInstance().createXY(mouseEvent_l.getX(), mouseEvent_l.getY())
        Self.active_SelectionTool = False
        Self.makeSelection()
    End Method
    

    Method mouseDragged(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
        Self.endPoint_SelectionTool = PointFactory_S.getInstance().createXY(mouseEvent_l.getX(), mouseEvent_l.getY())
    End Method
    

    Method keyPressed(keyEvent_l:KeyEvent)
        If keyEvent_l.getKeyCode() = keyEvent_l.VK_CONTROL Then
            Self.controlIdDown_SelectionTool = True
        End If
    End Method
    

    Method keyReleased(keyEvent_l:KeyEvent)
        If keyEvent_l.getKeyCode() = keyEvent_l.VK_CONTROL Then
            Self.controlIdDown_SelectionTool = False
        End If
    End Method
    

    Method keyTyped(keyEvent_l:KeyEvent)
    End Method
    

    Method duplicate:GraphicItemInterface()
        Return Null
    End Method
End Type

Type SelectionTool_S
    Global jinst:SelectionTool_S
    Field NAME:String

    Function jc:SelectionTool_S()
        If jinst = Null Then
            jinst = New SelectionTool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "Selection Tool"
    End Method
    

    Function getStaticName:String()
        Return SelectionTool_S.jc().NAME
    End Function
End Type

