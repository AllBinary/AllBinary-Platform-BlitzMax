' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses Color MutableTreeNode Points GPoint Exception Graphics JDouble IntegerDimension Node CanvasDom MouseEvent KeyEvent

Interface GraphicItemInterface
    Method getName:String()
    Method setColor(color_l:Color)
    Method getTreeNode:MutableTreeNode()
    Method getPointsInterface:Points()
    Method setPointsInterface(points_l:Points)
    Method isValid:Int()
    Method isActive:Int()
    Method deactivate()
    Method activate()
    Method setFulcrumPoint(point:GPoint)
    Method translate(x:Int, y:Int)
    Method setRotate(theta:Double)
    Method addRotate(theta:Double)
    Method setAngle(angle:Double)
    Method addAngle(angle:Double)
    Method getAngle:Double()
    Method paint(g:Graphics, canvasAngle:JDouble, dimension:IntegerDimension, x:Int, y:Int)
    Method toDom:Node(canvasDom_l:CanvasDom)
    Method removePoint:GPoint()
    Method addPoint(point:GPoint)
    Method mouseClicked(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
    Method mouseEntered(mouseEvent_l:MouseEvent)
    Method mouseExited(mouseEvent_l:MouseEvent)
    Method mousePressed(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
    Method mouseReleased(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
    Method mouseDragged(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
    Method mouseMoved(mouseEvent_l:MouseEvent, xPixelsPerCell:Int, yPixelsPerCell:Int)
    Method keyPressed(keyEvent_l:KeyEvent)
    Method keyReleased(keyEvent_l:KeyEvent)
    Method keyTyped(keyEvent_l:KeyEvent)
    Method duplicate:GraphicItemInterface()
End Interface

Type GraphicItemInterface_S
    Global jinst:GraphicItemInterface_S

    Function jc:GraphicItemInterface_S()
        If jinst = Null Then
            jinst = New GraphicItemInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

