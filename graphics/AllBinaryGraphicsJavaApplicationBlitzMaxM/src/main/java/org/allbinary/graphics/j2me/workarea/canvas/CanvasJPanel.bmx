' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.canvas
' juses JPanel MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener LogUtil GuiLog GameInputStrings GraphicItemInterface HashMap IntegerDimension DefaultMutableTreeNode CanvasTreeLabel WorkAreaJTreeJPanel Color BasicColorFactory Grid LOGGING Exception Dimension MutableTreeNode CanvasDom JInteger StdUtil PointFactory MyGraphicItemEventService GridLayout GraphicsException GPoint BasicArrayListD BasicArrayList LinesGraphicItem GraphicItemFactory VectorExplosionGenerator Points RandomRotationFactory VectorMirrorGenerator VectorCenterGenerator StatusFactory ToolFactory JDouble Graphics Node MouseStrings MouseEvent StringMaker PositionStrings CommonSeps CommonStrings KeyEvent MyGraphicItemEvent

Type CanvasJPanel Extends JPanel Implements MouseListener, MouseMotionListener, KeyListener, MyGraphicItemEventListener
    Field logUtil_t:LogUtil
    Field guiLog_CanvasJPanel_t:GuiLog
    Field gameInputStrings_CanvasJPanel_t:GameInputStrings
    Field selectedTool_CanvasJPanel:GraphicItemInterface
    Field graphicItemHashMap_CanvasJPanel:HashMap
    Field canvasDimension_CanvasJPanel:IntegerDimension
    Field angle_CanvasJPanel:Double
    Field canvasTreeNode_CanvasJPanel:DefaultMutableTreeNode
    Field frameLabel_CanvasJPanel:CanvasTreeLabel
    Field workAreaJTreeJPanel_CanvasJPanel_t:WorkAreaJTreeJPanel
    Field grid_CanvasJPanel_t:Grid

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CanvasJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.guiLog_CanvasJPanel_t = GuiLog_S.getInstance()
        Self.gameInputStrings_CanvasJPanel_t = GameInputStrings_S.getInstance()
        Self.selectedTool_CanvasJPanel = Null
        Self.angle_CanvasJPanel = 0.0:Double
    End Method
    

    Method jinit_CanvasJPanel:CanvasJPanel(workAreaJTreeJPanel_l:WorkAreaJTreeJPanel, dimension_l:Dimension, x:Int, y:Int)
        Self.jinit_JPanel()
        Self.jfields_CanvasJPanel()
        Self.grid_CanvasJPanel_t = New Grid.jinit_Grid()
        Try
            Self.workAreaJTreeJPanel_CanvasJPanel_t = workAreaJTreeJPanel_l
            Self.initComponents()
            Self.initMyComponents()
            Self.setSize(dimension_l)
            Self.setCanvasSize(x, y)
        Catch e:Exception
            If LOGGING_S.contains(LOGGING_S.jc().GRAPHICSCREATION) Then
                Self.guiLog_CanvasJPanel_t.put("Constructor Error", Self, "contructor", e)
            End If
        End Try
        Return Self
    End Method
    

    Method jinit_CanvasJPanel:CanvasJPanel(workAreaJTreeJPanel_l:WorkAreaJTreeJPanel, dimension_l:Dimension, canvasDom_l:CanvasDom)
        Self.jinit_JPanel()
        Self.jfields_CanvasJPanel()
        Self.grid_CanvasJPanel_t = New Grid.jinit_Grid(canvasDom_l.getGrid())
        Try
            Self.workAreaJTreeJPanel_CanvasJPanel_t = workAreaJTreeJPanel_l
            Self.initComponents()
            Self.initMyComponents()
            Self.setSize(dimension_l)
            Self.setCanvasSize(canvasDom_l.getDimension().getWidth(), canvasDom_l.getDimension().getHeight())
            Self.graphicItemHashMap_CanvasJPanel = canvasDom_l.getGraphicItemHashMap()
            Local graphicItemArray:Object[] = Self.graphicItemHashMap_CanvasJPanel.keySet().toArray()
            Local size:Int = graphicItemArray.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local graphicItemTreeNode:MutableTreeNode = MutableTreeNode(graphicItemArray[index])
                Self.canvasTreeNode_CanvasJPanel.add(graphicItemTreeNode)
                    index :+ 1
                Wend
            End If
            Self.repaint()
            Self.setAngle(canvasDom_l.getAngle())
            Self.workAreaJTreeJPanel_CanvasJPanel_t.updateTree()
            Self.workAreaJTreeJPanel_CanvasJPanel_t.expand()
            Self.workAreaJTreeJPanel_CanvasJPanel_t.repaint()
        Catch e:Exception
            If LOGGING_S.contains(LOGGING_S.jc().GRAPHICSCREATION) Then
                Self.guiLog_CanvasJPanel_t.put("Constructor Error", Self, "contructor", e)
            End If
        End Try
        Return Self
    End Method
    

    Method initMyComponents()
        Self.frameLabel_CanvasJPanel = New CanvasTreeLabel.jinit_CanvasTreeLabel("FrameLabel" + New JInteger.jinit_JInteger(CanvasJPanel_S.jc().frame).toString())
        Self.canvasTreeNode_CanvasJPanel = New DefaultMutableTreeNode.jinit_DefaultMutableTreeNode(Self.frameLabel_CanvasJPanel)
        CanvasJPanel_S.jc().frame :+ 1
        Self.workAreaJTreeJPanel_CanvasJPanel_t.add(Self.getTreeNode())
        Self.graphicItemHashMap_CanvasJPanel = StdUtil_S.getInstance().createHashMap()
        Self.grid_CanvasJPanel_t.grid = PointFactory_S.getInstance().createXY(0, 0)
        Self.setCanvasDimension(New IntegerDimension.jinit_IntegerDimension(0, 0))
        Self.selectedTool_CanvasJPanel = Null
        Self.addKeyListener(Self)
        Self.addMouseListener(Self)
        Self.addMouseMotionListener(Self)
        MyGraphicItemEventService_S.addListener(Self)
    End Method
    

    Method getTreeNode:MutableTreeNode()
        Return Self.canvasTreeNode_CanvasJPanel
    End Method
    

    Method initComponents()
        Self.setLayout(New GridLayout.jinit_GridLayout(1, 1))
    End Method
    

    Method setCanvasSize(x:Int, y:Int)
        Self.grid_CanvasJPanel_t.isGridPossible_f = True
        If x <= 0 Then
            Self.grid_CanvasJPanel_t.isGridPossible_f = False
            Throw New GraphicsException.jinit_GraphicsException("X Size Error: " + String(x), Self, "setWorkAreaSize")
        End If
        If y <= 0 Then
            Self.grid_CanvasJPanel_t.isGridPossible_f = False
            Throw New GraphicsException.jinit_GraphicsException("Y Size Error: " + String(y), Self, "setWorkAreaSize")
        End If
        If x > Self.getWidth() Then
            Self.grid_CanvasJPanel_t.isGridPossible_f = False
        End If
        If y > Self.getHeight() Then
            Self.grid_CanvasJPanel_t.isGridPossible_f = False
        End If
        Self.setCanvasDimension(New IntegerDimension.jinit_IntegerDimension(x, y))
        Self.grid_CanvasJPanel_t.isChanged = True
    End Method
    

    Method setGrid(point:GPoint)
        Self.setGrid(point.getX(), point.getY())
    End Method
    

    Method setGrid(xSize:Int, ySize:Int)
        Try
            If (xSize >= (Self.getCanvasDimension().getWidth() / 2)) Or (xSize < 1) Then
                Throw New GraphicsException.jinit_GraphicsException((("X Size Error: " + String(xSize)) + " WorkArea X: ") + String(Self.getCanvasDimension().getWidth()), Self, "setGrid")
            End If
            If (ySize >= (Self.getCanvasDimension().getHeight() / 2)) Or (ySize < 1) Then
                Throw New GraphicsException.jinit_GraphicsException((("Y Size Error" + String(ySize)) + " WorkArea Y: ") + String(Self.getCanvasDimension().getHeight()), Self, "setGrid")
            End If
            Self.grid_CanvasJPanel_t.grid = PointFactory_S.getInstance().createXY(xSize, ySize)
            Self.grid_CanvasJPanel_t.isChanged = True
        Catch e:Exception
        End Try
    End Method
    

    Method setDefaultGrid()
        Local xPixelsPerWorkAreaPixel:Int = Self.getWidth() / Self.getCanvasDimension().getWidth()
        Local yPixelsPerWorkAreaPixel:Int = Self.getHeight() / Self.getCanvasDimension().getHeight()
        Self.setGrid(1, 1)
        Self.grid_CanvasJPanel_t.isChanged = True
    End Method
    

    Method getAngle:Double()
        Return Self.angle_CanvasJPanel
    End Method
    

    Method setAngle(angle:Double)
        Self.angle_CanvasJPanel = angle
    End Method
    

    Method addAngle(angle:Double)
        Self.setAngle(Self.angle_CanvasJPanel + angle)
    End Method
    

    Method explodeAll()
        Local newPoints:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local graphicItemArray:Object[] = Self.getGraphicItemHashMap().keySet().toArray()
        Local size:Int = graphicItemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local graphicItemNode:MutableTreeNode = MutableTreeNode(graphicItemArray[index])
            Local graphicItem:GraphicItemInterface = GraphicItemInterface(Self.getGraphicItemHashMap().get(graphicItemNode))
            If graphicItem.getName() = LinesGraphicItem_S.getStaticName() Then
                #jl3
                While graphicItem.getPointsInterface().getSize() > 2
                    Local newGraphicItem:GraphicItemInterface = GraphicItemFactory_S.getInstance().getInstance(graphicItem.getName()).getInstance(Self)
                    Local pointOne:GPoint = GPoint_S.getInstance(graphicItem.removePoint())
                    Local pointTwo:GPoint = GPoint_S.getInstance(graphicItem.removePoint())
                    If (pointOne <> Null) And (pointTwo <> Null) Then
                        newGraphicItem.addPoint(pointOne)
                        newGraphicItem.addPoint(pointTwo)
                    End If
                    newPoints.add(newGraphicItem)
                Wend
            End If
                index :+ 1
            Wend
        End If
        Local size2:Int = newPoints.size()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size2
            Local newGraphicItem:GraphicItemInterface = GraphicItemInterface(newPoints.get(index))
            Self.canvasTreeNode_CanvasJPanel.add(newGraphicItem.getTreeNode())
            Self.getGraphicItemHashMap().put(newGraphicItem.getTreeNode(), newGraphicItem)
                index :+ 1
            Wend
        End If
        Self.workAreaJTreeJPanel_CanvasJPanel_t.updateTree()
        Self.workAreaJTreeJPanel_CanvasJPanel_t.expand()
        Self.workAreaJTreeJPanel_CanvasJPanel_t.repaint()
    End Method
    

    Method explode(howMuch:Int, explosionType:Int)
        Local graphicItemArray:Object[] = Self.getGraphicItemHashMap().keySet().toArray()
        Local size:Int = graphicItemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            Local item:GraphicItemInterface = GraphicItemInterface(Self.getGraphicItemHashMap().get(graphicItemArray[index]))
            Local basicArrayList_l:BasicArrayList = VectorExplosionGenerator_S.getInstance().createList(item.getPointsInterface().getPoints(), howMuch, VectorExplosionGenerator_S.getInstance().RANDOM)
            Local newPoints:Points = New Points.jinit_Points()
            newPoints.addPoints(basicArrayList_l)
            item.setPointsInterface(newPoints)
            Local angleDelta:Int = RandomRotationFactory_S.getInstance().getNextRandomAngle(howMuch)
            item.setAngle(angleDelta)
                index :+ 1
            Wend
        End If
        Self.repaint()
    End Method
    

    Method mirror()
        Local width:Int = Self.getCanvasDimension().getWidth()
        Local graphicItemArray:Object[] = Self.getGraphicItemHashMap().keySet().toArray()
        Local size:Int = graphicItemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl6
            While index < size
            Local item:GraphicItemInterface = GraphicItemInterface(Self.getGraphicItemHashMap().get(graphicItemArray[index]))
            Local basicArrayList_l:BasicArrayList = VectorMirrorGenerator_S.getInstance().getInstance(item.getPointsInterface().getPoints(), width)
            Local newPoints:Points = New Points.jinit_Points()
            newPoints.addPoints(basicArrayList_l)
            item.setPointsInterface(newPoints)
                index :+ 1
            Wend
        End If
        Self.repaint()
    End Method
    

    Method center()
        New VectorCenterGenerator.jinit_VectorCenterGenerator().transform(Self.getGraphicItemHashMap())
        Self.repaint()
    End Method
    

    Method setNewTool()
        Try
            StatusFactory_S.getInstance().setStatus("Tool Selected")
            Self.selectedTool_CanvasJPanel = ToolFactory_S.getInstance().getSelectedToolFactory().getInstance(Self)
            Local newNode:MutableTreeNode = Self.selectedTool_CanvasJPanel.getTreeNode()
            Self.getGraphicItemHashMap().put(newNode, Self.selectedTool_CanvasJPanel)
            Self.canvasTreeNode_CanvasJPanel.add(newNode)
            If Self.getSelectedTool() = Null Then
                Throw New GraphicsException.jinit_GraphicsException("No Tool Selected", Self, "setSelectedTool")
            End If
        Catch e:Exception
        End Try
    End Method
    

    Method duplicateGraphicItem(graphicItem:GraphicItemInterface)
        Local graphicItemClone:GraphicItemInterface = graphicItem.duplicate()
        Self.getGraphicItemHashMap().put(graphicItemClone.getTreeNode(), graphicItemClone)
        Self.canvasTreeNode_CanvasJPanel.add(graphicItemClone.getTreeNode())
    End Method
    

    Method duplicateGraphicItemHashMap(hashMap_l:HashMap)
        Local mutableTreeNodeArray:Object[] = hashMap_l.keySet().toArray()
        Local size:Int = mutableTreeNodeArray.Length
        If 1 Then
            Local index:Int = 0
            #jl7
            While index < size
            Local treeNode:MutableTreeNode = MutableTreeNode(mutableTreeNodeArray[index])
            Local graphicItem:GraphicItemInterface = GraphicItemInterface(hashMap_l.get(treeNode))
            Self.duplicateGraphicItem(graphicItem)
                index :+ 1
            Wend
        End If
    End Method
    

    Method getGraphicItemHashMap:HashMap()
        Return Self.graphicItemHashMap_CanvasJPanel
    End Method
    

    Method getXPixelsPerWorkAreaPixel:Int()
        Local x:Int = (Self.getGrid().grid.getX() * (Self.getWidth() - 10)) / Self.getCanvasDimension().getWidth()
        If Self.getGrid().getZoom() = 1 Then
            Return 1
        Else
            Return x
        End If
        Return 0
    End Method
    

    Method getYPixelsPerWorkAreaPixel:Int()
        Local y:Int = (Self.getGrid().grid.getY() * (Self.getHeight() - 10)) / Self.getCanvasDimension().getHeight()
        If Self.getGrid().getZoom() = 1 Then
            Return 1
        Else
            Return y
        End If
        Return 0
    End Method
    

    Method getSelectedTool:GraphicItemInterface()
        Return Self.selectedTool_CanvasJPanel
    End Method
    

    Method drawItems(graphics_l:Graphics)
        Local angleDouble:JDouble = New JDouble.jinit_JDouble(Self.angle_CanvasJPanel)
        Local graphicItemArray:Object[] = Self.getGraphicItemHashMap().keySet().toArray()
        Local size:Int = graphicItemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl8
            While index < size
            Local item:GraphicItemInterface = GraphicItemInterface(Self.getGraphicItemHashMap().get(graphicItemArray[index]))
            item.paint(graphics_l, angleDouble, Self.getCanvasDimension(), Self.getXPixelsPerWorkAreaPixel(), Self.getYPixelsPerWorkAreaPixel())
                index :+ 1
            Wend
        End If
    End Method
    

    Method drawGrid(graphics_l:Graphics)
        Local xAdjust:Int = (Self.getWidth() Mod Self.getXPixelsPerWorkAreaPixel()) / 2
        Local yAdjust:Int = (Self.getHeight() Mod Self.getYPixelsPerWorkAreaPixel()) / 2
        Local xLeft:Int = xAdjust
        Local yUpper:Int = yAdjust
        Local xRight:Int = Self.getWidth() - xAdjust
        Local yLower:Int = Self.getHeight() - yAdjust
        graphics_l.setColor(CanvasJPanel_S.jc().gridColor)
        If 1 Then
            Local value:Int = yAdjust
            #jl9
            While value <= (Self.getHeight() - yAdjust)
            graphics_l.drawLine(xLeft, value, xRight, value)
                value :+ Self.getYPixelsPerWorkAreaPixel()
            Wend
        End If
        If 1 Then
            Local value:Int = xAdjust
            #jl10
            While value <= (Self.getWidth() - xAdjust)
            graphics_l.drawLine(value, yUpper, value, yLower)
                value :+ Self.getYPixelsPerWorkAreaPixel()
            Wend
        End If
    End Method
    

    Method paint(graphics_l:Graphics)
        Try
            If Self.getGrid().isChanged Then
                graphics_l.setColor(CanvasJPanel_S.jc().backgroundColor)
                graphics_l.fillRect(0, 0, Self.getWidth(), Self.getHeight())
                If ((Self.getGrid().getZoom() > 2) And Self.getGrid().isGridOn_f) And Self.getGrid().isGridPossible_f Then
                    Self.setDefaultGrid()
                    Self.drawGrid(graphics_l)
                End If
                Self.drawItems(graphics_l)
                graphics_l.drawString(New JDouble.jinit_JDouble(Self.getAngle()).toString(), Self.getWidth() - 75, Self.getHeight() - 15)
                Self.grid_CanvasJPanel_t.isChanged = False
            End If
        Catch e:Exception
        End Try
    End Method
    

    Method repaint()
        If Self.grid_CanvasJPanel_t <> Null Then
            Self.grid_CanvasJPanel_t.isChanged = True
        End If
        Super.repaint()
    End Method
    

    Method toDom:Node()
        Return New CanvasDom.jinit_CanvasDom(Self).toDom()
    End Method
    

    Method changed()
        Self.grid_CanvasJPanel_t.isChanged = True
    End Method
    

    Method mouseClicked(mouseEvent_l:MouseEvent)
        StatusFactory_S.getInstance().setStatusNoLog(MouseStrings_S.getInstance().MOUSE_CLICKED_LABEL + Self.logMouseEvent(mouseEvent_l))
        If (Self.getSelectedTool() <> Null) And Self.getSelectedTool().isActive() Then
            Local graphicItem:GraphicItemInterface = Self.getSelectedTool()
            graphicItem.mouseClicked(mouseEvent_l, Self.getXPixelsPerWorkAreaPixel(), Self.getYPixelsPerWorkAreaPixel())
        Else
            Self.setNewTool()
            Local graphicItem:GraphicItemInterface = Self.getSelectedTool()
            If graphicItem <> Null Then
                graphicItem.mouseClicked(mouseEvent_l, Self.getXPixelsPerWorkAreaPixel(), Self.getYPixelsPerWorkAreaPixel())
            End If
        End If
        Self.grid_CanvasJPanel_t.isChanged = True
        Self.repaint()
        Self.workAreaJTreeJPanel_CanvasJPanel_t.updateTree()
        Self.workAreaJTreeJPanel_CanvasJPanel_t.expand()
        Self.workAreaJTreeJPanel_CanvasJPanel_t.repaint()
    End Method
    

    Method mouseEntered(mouseEvent_l:MouseEvent)
        StatusFactory_S.getInstance().setStatusNoLog(Self.logMouseEvent(mouseEvent_l))
    End Method
    

    Method mouseExited(mouseEvent_l:MouseEvent)
        StatusFactory_S.getInstance().setStatusNoLog(Self.logMouseEvent(mouseEvent_l))
    End Method
    

    Method mousePressed(mouseEvent_l:MouseEvent)
        StatusFactory_S.getInstance().setStatusNoLog(MouseStrings_S.getInstance().MOUSE_PRESSED_LABEL + Self.logMouseEvent(mouseEvent_l))
        If Self.getSelectedTool() <> Null Then
            Local graphicItem:GraphicItemInterface = Self.getSelectedTool()
            graphicItem.mousePressed(mouseEvent_l, Self.getXPixelsPerWorkAreaPixel(), Self.getYPixelsPerWorkAreaPixel())
        End If
        Self.requestFocus()
        Self.grid_CanvasJPanel_t.isChanged = True
        Self.repaint()
    End Method
    

    Method mouseReleased(mouseEvent_l:MouseEvent)
        StatusFactory_S.getInstance().setStatusNoLog(MouseStrings_S.getInstance().MOUSE_RELEASED_LABEL + Self.logMouseEvent(mouseEvent_l))
        Local graphicItem:GraphicItemInterface = Self.getSelectedTool()
        If graphicItem <> Null Then
            graphicItem.mouseReleased(mouseEvent_l, Self.getXPixelsPerWorkAreaPixel(), Self.getYPixelsPerWorkAreaPixel())
        End If
        Self.requestFocus()
        Self.grid_CanvasJPanel_t.isChanged = True
        Self.repaint()
    End Method
    

    Method mouseDragged(mouseEvent_l:MouseEvent)
        StatusFactory_S.getInstance().setStatusNoLog(MouseStrings_S.getInstance().MOUSE_DRAGGED_LABEL + Self.logMouseEvent(mouseEvent_l))
        Local graphicItem:GraphicItemInterface = Self.getSelectedTool()
        If graphicItem <> Null Then
            graphicItem.mouseDragged(mouseEvent_l, Self.getXPixelsPerWorkAreaPixel(), Self.getYPixelsPerWorkAreaPixel())
        End If
        Self.requestFocus()
        Self.grid_CanvasJPanel_t.isChanged = True
        Self.repaint()
    End Method
    

    Method mouseMoved(mouseEvent_l:MouseEvent)
        StatusFactory_S.getInstance().setStatusNoLog(MouseStrings_S.getInstance().MOUSE_MOVED_LABEL + Self.logMouseEvent(mouseEvent_l))
        If (Self.getSelectedTool() <> Null) And Self.getSelectedTool().isActive() Then
            Local graphicItem:GraphicItemInterface = Self.getSelectedTool()
            graphicItem.mouseMoved(mouseEvent_l, Self.getXPixelsPerWorkAreaPixel(), Self.getYPixelsPerWorkAreaPixel())
        End If
        Self.requestFocus()
        Self.grid_CanvasJPanel_t.isChanged = True
        Self.repaint()
    End Method
    

    Method logMouseEvent:String(mouseEvent_l:MouseEvent)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(PositionStrings_S.getInstance().X_LABEL)
        stringBuffer.appendint(mouseEvent_l.getX() / Self.getXPixelsPerWorkAreaPixel())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(PositionStrings_S.getInstance().Y_LABEL)
        stringBuffer.appendint(mouseEvent_l.getY() / Self.getYPixelsPerWorkAreaPixel())
        Return stringBuffer.toString()
    End Method
    

    Method keyPressed(keyEvent_l:KeyEvent)
        StatusFactory_S.getInstance().setStatus("Key Pressed")
        Try
            Local graphicItemArray:Object[] = Self.graphicItemHashMap_CanvasJPanel.keySet().toArray()
            Local size:Int = graphicItemArray.Length
            If 1 Then
                Local index:Int = 0
                #jl11
                While index < size
                Local graphicItemInterface_l:GraphicItemInterface = GraphicItemInterface(Self.graphicItemHashMap_CanvasJPanel.get(graphicItemArray[index]))
                Local keyCode:Int = keyEvent_l.getKeyCode()
                If graphicItemInterface_l.isActive() Then
                    If keyCode = keyEvent_l.VK_UP Then
                        graphicItemInterface_l.translate(0, -1)
                    ElseIf keyCode = keyEvent_l.VK_DOWN Then
                        graphicItemInterface_l.translate(0, 1)
                    ElseIf keyCode = keyEvent_l.VK_LEFT Then
                        graphicItemInterface_l.translate(-1, 0)
                    ElseIf keyCode = keyEvent_l.VK_RIGHT Then
                        graphicItemInterface_l.translate(1, 0)
                    End If
                End If
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, Self.gameInputStrings_CanvasJPanel_t.KEY_PRESSED, e)
        End Try
        If (Self.getSelectedTool() <> Null) And Self.getSelectedTool().isActive() Then
            StatusFactory_S.getInstance().setStatus("Key Pressed for Tool")
            Local graphicItem:GraphicItemInterface = Self.getSelectedTool()
            graphicItem.keyPressed(keyEvent_l)
        Else
            Self.setNewTool()
        End If
        Self.grid_CanvasJPanel_t.isChanged = True
        Self.repaint()
    End Method
    

    Method keyReleased(keyEvent_l:KeyEvent)
    End Method
    

    Method keyTyped(keyEvent_l:KeyEvent)
    End Method
    

    Method delete_(evt:MyGraphicItemEvent)
        Self.getGraphicItemHashMap().remove(evt.getTreeNode())
        Self.workAreaJTreeJPanel_CanvasJPanel_t.updateTree()
        Self.workAreaJTreeJPanel_CanvasJPanel_t.expand()
        Self.workAreaJTreeJPanel_CanvasJPanel_t.repaint()
    End Method
    

    Method deselect(evt:MyGraphicItemEvent)
        Local graphicItemInterface_l:GraphicItemInterface = GraphicItemInterface(Self.getGraphicItemHashMap().get(evt.getTreeNode()))
        If graphicItemInterface_l <> Null Then
            graphicItemInterface_l.setColor(Color_S.jc().WHITE)
            graphicItemInterface_l.deactivate()
            Self.workAreaJTreeJPanel_CanvasJPanel_t.repaint()
        End If
    End Method
    

    Method highlight(evt:MyGraphicItemEvent)
        Local graphicItemInterface_l:GraphicItemInterface = GraphicItemInterface(Self.getGraphicItemHashMap().get(evt.getTreeNode()))
        If graphicItemInterface_l <> Null Then
            graphicItemInterface_l.setColor(Color_S.jc().YELLOW)
            graphicItemInterface_l.activate()
            Self.workAreaJTreeJPanel_CanvasJPanel_t.repaint()
        End If
    End Method
    

    Method duplicate:CanvasJPanel()
        Local newCanvasJPanel:CanvasJPanel = New CanvasJPanel.jinit_CanvasJPanel(Self.workAreaJTreeJPanel_CanvasJPanel_t, Self.getSize(), Self.getCanvasDimension().getWidth(), Self.getCanvasDimension().getHeight())
        newCanvasJPanel.setGrid(Self.getGrid().getGrid())
        newCanvasJPanel.setAngle(Self.getAngle())
        newCanvasJPanel.duplicateGraphicItemHashMap(Self.getGraphicItemHashMap())
        Self.workAreaJTreeJPanel_CanvasJPanel_t.updateTree()
        Self.workAreaJTreeJPanel_CanvasJPanel_t.expand()
        Self.workAreaJTreeJPanel_CanvasJPanel_t.repaint()
        Return newCanvasJPanel
    End Method
    

    Method duplicate(event:MyGraphicItemEvent)
        Local treeNode:MutableTreeNode = event.getTreeNode()
        Local graphicItem:GraphicItemInterface = GraphicItemInterface(Self.getGraphicItemHashMap().get(treeNode))
        If graphicItem <> Null Then
            Self.duplicateGraphicItem(graphicItem)
            Self.workAreaJTreeJPanel_CanvasJPanel_t.updateTree()
            Self.workAreaJTreeJPanel_CanvasJPanel_t.expand()
            Self.workAreaJTreeJPanel_CanvasJPanel_t.repaint()
        End If
    End Method
    

    Method rotate(event:MyGraphicItemEvent)
        Local treeNode:MutableTreeNode = event.getTreeNode()
        Local graphicItem:GraphicItemInterface = GraphicItemInterface(Self.getGraphicItemHashMap().get(treeNode))
        If graphicItem <> Null Then
            graphicItem.addAngle(event.getAngle())
        End If
    End Method
    

    Method getCanvasDimension:IntegerDimension()
        Return Self.canvasDimension_CanvasJPanel
    End Method
    

    Method setCanvasDimension(canvasDimension:IntegerDimension)
        Self.canvasDimension_CanvasJPanel = canvasDimension
    End Method
    

    Method getGrid:Grid()
        Return Self.grid_CanvasJPanel_t
    End Method
End Type

Type CanvasJPanel_S
    Global jinst:CanvasJPanel_S
    Field frame:Int
    Field gridColor:Color
    Field backgroundColor:Color

    Function jc:CanvasJPanel_S()
        If jinst = Null Then
            jinst = New CanvasJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.frame = 0
        Self.gridColor = New Color.jinit_Color(BasicColorFactory_S.getInstance().WHITE.intValue())
        Self.backgroundColor = New Color.jinit_Color(BasicColorFactory_S.getInstance().CLEAR_COLOR.intValue())
    End Method
End Type

