' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.canvas
' juses GraphicsStrings HashMap IntegerDimension Grid PointFactory Exception StdUtil DomHelper Node JDouble JInteger JBoolean BasicArrayList GraphicItemFactory CanvasJPanel WorkAreaJPanel Document GPoint VectorCenterGenerator GraphicItemInterface LinesGraphicItem

Type CanvasDom Extends JObject
    Field graphicsStrings_CanvasDom_t:GraphicsStrings
    Field graphicItemHashMap_CanvasDom:HashMap
    Field angle_CanvasDom:Double
    Field dimension_CanvasDom:IntegerDimension
    Field grid_CanvasDom_t:Grid

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CanvasDom()
        Self.graphicsStrings_CanvasDom_t = GraphicsStrings_S.getInstance()
    End Method
    

    Method jinit_CanvasDom:CanvasDom(canvasNode:Node)
        Self.jfields_CanvasDom()
        Self.grid_CanvasDom_t = New Grid.jinit_Grid()
        Self.grid_CanvasDom_t.grid = PointFactory_S.getInstance().createXY(0, 0)
        Self.dimension_CanvasDom = New IntegerDimension.jinit_IntegerDimension(0, 0)
        Local name:String = canvasNode.getNodeName()
        If (name).Compare(CanvasDom_S.jc().FRAME) = 0 Then
            Self.graphicItemHashMap_CanvasDom = StdUtil_S.getInstance().createHashMap()
            Local angleNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().ROTATE, canvasNode.getChildNodes())
            Local angleTextNode:Node = angleNode.getFirstChild()
            Local angle:Double = New JDouble.jinit_JDouble(angleTextNode.getNodeValue()).doubleValue()
            Self.setAngle(angle)
            Local sizeNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().SIZE, canvasNode.getChildNodes())
            Local xNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().X, sizeNode.getChildNodes())
            Local xTextNode:Node = xNode.getFirstChild()
            Local x:Int = New JInteger.jinit_JInteger(xTextNode.getNodeValue()).intValue()
            Local yNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().Y, sizeNode.getChildNodes())
            Local yTextNode:Node = yNode.getFirstChild()
            Local y:Int = New JInteger.jinit_JInteger(yTextNode.getNodeValue()).intValue()
            Self.setWorkArea(x, y)
            Local zoomNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().ZOOM, canvasNode.getChildNodes())
            Local zoomTextNode:Node = zoomNode.getFirstChild()
            Self.grid_CanvasDom_t.setZoom(New JInteger.jinit_JInteger(zoomTextNode.getNodeValue()).intValue())
            Local gridNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().GRID, canvasNode.getChildNodes())
            Local gridSizeNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().SIZE, gridNode.getChildNodes())
            Local gridXNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().X, gridSizeNode.getChildNodes())
            Local gridXTextNode:Node = gridXNode.getFirstChild()
            Local gridX:Int = New JInteger.jinit_JInteger(gridXTextNode.getNodeValue()).intValue()
            Local gridYNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().Y, gridSizeNode.getChildNodes())
            Local gridYTextNode:Node = gridYNode.getFirstChild()
            Local gridY:Int = New JInteger.jinit_JInteger(gridYTextNode.getNodeValue()).intValue()
            Self.setGrid(gridX, gridY)
            Local enableNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().ENABLED, gridNode.getChildNodes())
            Local enableTextNode:Node = enableNode.getFirstChild()
            Self.grid_CanvasDom_t.showGrid(New JBoolean.jinit_JBoolean(enableTextNode.getNodeValue()).booleanValue())
            Local possibleNode:Node = DomHelper_S.getInstance().searchNodeList(CanvasDom_S.jc().POSSIBLE, gridNode.getChildNodes())
            Local possibleTextNode:Node = possibleNode.getFirstChild()
            Self.grid_CanvasDom_t.isGridPossible_f = New JBoolean.jinit_JBoolean(possibleTextNode.getNodeValue()).booleanValue()
            Local graphicItemNodeList:BasicArrayList = DomHelper_S.getInstance().getChildrenWithoutTextNodes(CanvasDom_S.jc().GRAPHICITEMS, canvasNode.getChildNodes())
            If graphicItemNodeList <> Null Then
                Self.graphicItemHashMap_CanvasDom = GraphicItemFactory_S.getInstance().getInstance(graphicItemNodeList)
            End If
        Else
            Throw New Exception.jinit_Exception("Frame Element Not Found but Found: " + name)
        End If
        Return Self
    End Method
    

    Method jinit_CanvasDom:CanvasDom(canvasJPanel_l:CanvasJPanel)
        Self.jfields_CanvasDom()
        Self.angle_CanvasDom = canvasJPanel_l.getAngle()
        Self.graphicItemHashMap_CanvasDom = canvasJPanel_l.getGraphicItemHashMap()
        Self.dimension_CanvasDom = canvasJPanel_l.getCanvasDimension()
        Self.grid_CanvasDom_t = New Grid.jinit_Grid(canvasJPanel_l.getGrid())
        Self.angle_CanvasDom = canvasJPanel_l.getAngle()
        Return Self
    End Method
    

    Method getAngle:Double()
        Return Self.angle_CanvasDom
    End Method
    

    Method getGraphicItemHashMap:HashMap()
        Return Self.graphicItemHashMap_CanvasDom
    End Method
    

    Method setAngle(angle:Double)
        Self.angle_CanvasDom = angle
    End Method
    

    Method setWorkArea(x:Int, y:Int)
        Self.setDimension(New IntegerDimension.jinit_IntegerDimension(x, y))
    End Method
    

    Method setGrid(gridX:Int, gridY:Int)
        Self.grid_CanvasDom_t.grid = PointFactory_S.getInstance().createXY(gridX, gridY)
    End Method
    

    Method getPointNode:Node(point:GPoint, pointName:String)
        Local document_l:Document = WorkAreaJPanel_S.getDocument()
        Local pointNode:Node = Node(document_l.createElement(pointName))
        Local xNode:Node = Node(document_l.createElement(CanvasDom_S.jc().X))
        Local xTextNode:Node = Node(document_l.createTextNode(JInteger_S.toString(point.getX())))
        xNode.appendChild(xTextNode)
        Local yNode:Node = Node(document_l.createElement(CanvasDom_S.jc().Y))
        Local yTextNode:Node = Node(document_l.createTextNode(JInteger_S.toString(point.getY())))
        yNode.appendChild(yTextNode)
        pointNode.appendChild(xNode)
        pointNode.appendChild(yNode)
        Return pointNode
    End Method
    

    Method toDom:Node()
        Local document_l:Document = WorkAreaJPanel_S.getDocument()
        Local frameNode:Node = Node(document_l.createElement(CanvasDom_S.jc().FRAME))
        Local angleNode:Node = Node(document_l.createElement(CanvasDom_S.jc().ROTATE))
        Local angleTextNode:Node = Node(document_l.createTextNode(New JDouble.jinit_JDouble(Self.getAngle()).toString()))
        angleNode.appendChild(angleTextNode)
        Local sizeNode:Node = Node(Self.getPointNode(PointFactory_S.getInstance().createXY(Self.getDimension().getWidth(), Self.getDimension().getHeight()), CanvasDom_S.jc().SIZE))
        Local zoomNode:Node = Node(document_l.createElement(CanvasDom_S.jc().ZOOM))
        Local zoomTextNode:Node = Node(document_l.createTextNode(New JInteger.jinit_JInteger(Self.getGrid().getZoom()).toString()))
        zoomNode.appendChild(zoomTextNode)
        Local gridNode:Node = Node(document_l.createElement(CanvasDom_S.jc().GRID))
        Local gridSizeNode:Node = Node(Self.getPointNode(Self.getGrid().grid, CanvasDom_S.jc().SIZE))
        gridNode.appendChild(gridSizeNode)
        Local enableNode:Node = Node(document_l.createElement(CanvasDom_S.jc().ENABLED))
        Local enableTextNode:Node = Node(document_l.createTextNode(New JBoolean.jinit_JBoolean(Self.getGrid().isGridOn()).toString()))
        enableNode.appendChild(enableTextNode)
        gridNode.appendChild(enableNode)
        Local possibleNode:Node = Node(document_l.createElement(CanvasDom_S.jc().POSSIBLE))
        Local possibleTextNode:Node = Node(document_l.createTextNode(New JBoolean.jinit_JBoolean(Self.getGrid().isGridPossible()).toString()))
        possibleNode.appendChild(possibleTextNode)
        gridNode.appendChild(possibleNode)
        Local realSizeNode:Node = Node(document_l.createElement(CanvasDom_S.jc().REAL_SIZE))
        Local vectorCenterGenerator_l:VectorCenterGenerator = New VectorCenterGenerator.jinit_VectorCenterGenerator()
        vectorCenterGenerator_l.calculate(Self.getGraphicItemHashMap())
        Local widthNode:Node = Node(document_l.createElement(Self.graphicsStrings_CanvasDom_t.WIDTH))
        Local widthTextNode:Node = Node(document_l.createTextNode(JInteger_S.toString(vectorCenterGenerator_l.getWidth())))
        widthNode.appendChild(widthTextNode)
        realSizeNode.appendChild(widthNode)
        Local heightNode:Node = Node(document_l.createElement(Self.graphicsStrings_CanvasDom_t.HEIGHT))
        Local heightTextNode:Node = Node(document_l.createTextNode(JInteger_S.toString(vectorCenterGenerator_l.getHeight())))
        heightNode.appendChild(heightTextNode)
        realSizeNode.appendChild(heightNode)
        frameNode.appendChild(angleNode)
        frameNode.appendChild(sizeNode)
        frameNode.appendChild(zoomNode)
        frameNode.appendChild(gridNode)
        frameNode.appendChild(realSizeNode)
        Local graphicItemNode:Node = Node(document_l.createElement(CanvasDom_S.jc().GRAPHICITEMS))
        Local graphicItemArray:Object[] = Self.getGraphicItemHashMap().keySet().toArray()
        Local size:Int = graphicItemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local item:GraphicItemInterface = GraphicItemInterface(Self.graphicItemHashMap_CanvasDom.get(graphicItemArray[index]))
            If item.getName() = LinesGraphicItem_S.getStaticName() Then
                If item.isValid() Then
                    graphicItemNode.appendChild(item.toDom(Self))
                End If
            End If
                index :+ 1
            Wend
        End If
        frameNode.appendChild(graphicItemNode)
        Return frameNode
    End Method
    

    Method getDimension:IntegerDimension()
        Return Self.dimension_CanvasDom
    End Method
    

    Method setDimension(dimension:IntegerDimension)
        Self.dimension_CanvasDom = dimension
    End Method
    

    Method getGrid:Grid()
        Return Self.grid_CanvasDom_t
    End Method
End Type

Type CanvasDom_S
    Global jinst:CanvasDom_S
    Field FRAME:String
    Field ROTATE:String
    Field SIZE:String
    Field X:String
    Field Y:String
    Field ZOOM:String
    Field GRID:String
    Field ENABLED:String
    Field POSSIBLE:String
    Field GRAPHICITEMS:String
    Field REAL_SIZE:String

    Function jc:CanvasDom_S()
        If jinst = Null Then
            jinst = New CanvasDom_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.FRAME = "frame"
        Self.ROTATE = "rotate"
        Self.SIZE = "size"
        Self.X = "X"
        Self.Y = "Y"
        Self.ZOOM = "zoom"
        Self.GRID = "grid"
        Self.ENABLED = "enabled"
        Self.POSSIBLE = "possible"
        Self.GRAPHICITEMS = "graphicItems"
        Self.REAL_SIZE = "realSize"
    End Method
End Type

