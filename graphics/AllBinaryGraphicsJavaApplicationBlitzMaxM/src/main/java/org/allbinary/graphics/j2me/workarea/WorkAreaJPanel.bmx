' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea
' juses JPanel WorkAreaJPanelInterface MyCanvasEventListener EventListener Runnable LogUtil LinkedList Document PropertiesJPanel WorkAreaJTreeJPanel CanvasJPanel Component Exception Dimension BasicArrayList Node CanvasDom LOGGING WorkAreaDom GridLayout GridBagLayout GridBagConstraints ToolJPanel MyCanvasEventService StdUtil HashMap JInteger MutableTreeNode DomHelper KeyAdapter KeyEvent StatusFactory MyCanvasEvent Thread

Type WorkAreaJPanel Extends JPanel Implements WorkAreaJPanelInterface, MyCanvasEventListener, EventListener, Runnable
    Field logUtil_t:LogUtil
    Field canvasJPanelList_WorkAreaJPanel:LinkedList
    Field canvasHolderJPanel_WorkAreaJPanel:JPanel
    Field name_WorkAreaJPanel:String
    Field selectedFrame_WorkAreaJPanel:Int
    Field propertiesJPanel_WorkAreaJPanel_t:PropertiesJPanel
    Field workAreaJTreeJPanel_WorkAreaJPanel_t:WorkAreaJTreeJPanel
    Field isPlaying_WorkAreaJPanel_f:Int
    Field innerJPanel_WorkAreaJPanel:JPanel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkAreaJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.isPlaying_WorkAreaJPanel_f = False
    End Method
    

    Method jinit_WorkAreaJPanel:WorkAreaJPanel(name:String, dimension_l:Dimension, x:Int, y:Int)
        Self.jinit_JPanel()
        Self.jfields_WorkAreaJPanel()
        Try
            Self.initComponents()
            Self.name_WorkAreaJPanel = name
            Self.initMyComponents(dimension_l)
            Self.workAreaJTreeJPanel_WorkAreaJPanel_t = New WorkAreaJTreeJPanel.jinit_WorkAreaJTreeJPanel(Self.name_WorkAreaJPanel)
            Local canvasJPanel_l:CanvasJPanel = New CanvasJPanel.jinit_CanvasJPanel(Self.workAreaJTreeJPanel_WorkAreaJPanel_t, Self.getSize(), x, y)
            Self.canvasJPanelList_WorkAreaJPanel.add(canvasJPanel_l)
            Self.selectedFrame_WorkAreaJPanel = 0
            Self.propertiesJPanel_WorkAreaJPanel_t.set(Self.workAreaJTreeJPanel_WorkAreaJPanel_t)
            Self.canvasHolderJPanel_WorkAreaJPanel.add(Component(canvasJPanel_l))
        Catch e:Exception
            Throw e
        End Try
        Return Self
    End Method
    

    Method jinit_WorkAreaJPanel:WorkAreaJPanel(workAreaDom_l:WorkAreaDom, dimension_l:Dimension)
        Self.jinit_JPanel()
        Self.jfields_WorkAreaJPanel()
        Try
            Self.initComponents()
            Self.name_WorkAreaJPanel = workAreaDom_l.getName()
            Self.initMyComponents(dimension_l)
            Local canvasNodeList:BasicArrayList = workAreaDom_l.getCanvasNodes()
            Local numberOfFrames:Int = canvasNodeList.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < numberOfFrames
                Local node_l:Node = Node(canvasNodeList.get(index))
                Local canvasJPanel_l:CanvasJPanel = New CanvasJPanel.jinit_CanvasJPanel(Self.workAreaJTreeJPanel_WorkAreaJPanel_t, Self.getSize(), New CanvasDom.jinit_CanvasDom(node_l))
                Self.canvasJPanelList_WorkAreaJPanel.add(canvasJPanel_l)
                    index :+ 1
                Wend
            End If
            Self.selectedFrame_WorkAreaJPanel = 0
            Self.canvasHolderJPanel_WorkAreaJPanel.add(Component(Self.getCurrentFrame()))
            Self.propertiesJPanel_WorkAreaJPanel_t.set(Self.workAreaJTreeJPanel_WorkAreaJPanel_t)
        Catch e:Exception
            If LOGGING_S.contains(LOGGING_S.jc().LOADINGERROR) Then
                Self.logUtil_t.put("Constructor Error", Self, "WorkAreaJPanel", e)
            End If
            Throw e
        End Try
        Return Self
    End Method
    

    Method initMyComponents(dimension_l:Dimension)
        Self.workAreaJTreeJPanel_WorkAreaJPanel_t = New WorkAreaJTreeJPanel.jinit_WorkAreaJTreeJPanel(Self.name_WorkAreaJPanel)
        Self.canvasHolderJPanel_WorkAreaJPanel = New JPanel.jinit_JPanel()
        Self.canvasHolderJPanel_WorkAreaJPanel.setSize(dimension_l)
        Self.canvasHolderJPanel_WorkAreaJPanel.setLayout(New GridLayout.jinit_GridLayout(1, 1))
        Self.setSize(dimension_l)
        Self.canvasJPanelList_WorkAreaJPanel = New LinkedList.jinit_LinkedList()
        Local gridBagLayout_l:GridBagLayout = New GridBagLayout.jinit_GridBagLayout()
        Local gridBagConstraints_l:GridBagConstraints = New GridBagConstraints.jinit_GridBagConstraints()
        Self.innerJPanel_WorkAreaJPanel.setLayout(gridBagLayout_l)
        gridBagConstraints_l.gridx = 0
        gridBagConstraints_l.gridy = 0
        gridBagConstraints_l.gridwidth = 1
        gridBagConstraints_l.fill = GridBagConstraints_S.jc().BOTH
        gridBagConstraints_l.weightx = 0.05:Double
        gridBagConstraints_l.weighty = 0.05:Double
        Local toolJPanel_l:ToolJPanel = New ToolJPanel.jinit_ToolJPanel()
        gridBagLayout_l.setConstraints(toolJPanel_l, gridBagConstraints_l)
        Self.innerJPanel_WorkAreaJPanel.add(toolJPanel_l)
        gridBagConstraints_l = New GridBagConstraints.jinit_GridBagConstraints()
        gridBagConstraints_l.gridx = 1
        gridBagConstraints_l.gridy = 0
        gridBagConstraints_l.gridwidth = 6
        gridBagConstraints_l.fill = GridBagConstraints_S.jc().BOTH
        gridBagConstraints_l.weightx = 1
        gridBagConstraints_l.weighty = 1
        gridBagLayout_l.setConstraints(Self.canvasHolderJPanel_WorkAreaJPanel, gridBagConstraints_l)
        Self.innerJPanel_WorkAreaJPanel.add(Self.canvasHolderJPanel_WorkAreaJPanel)
        gridBagConstraints_l = New GridBagConstraints.jinit_GridBagConstraints()
        gridBagConstraints_l.gridx = 8
        gridBagConstraints_l.gridy = 0
        gridBagConstraints_l.gridwidth = GridBagConstraints_S.jc().REMAINDER
        gridBagConstraints_l.fill = GridBagConstraints_S.jc().BOTH
        gridBagConstraints_l.weightx = 0.1:Double
        gridBagConstraints_l.weighty = 0.1:Double
        Self.propertiesJPanel_WorkAreaJPanel_t = New PropertiesJPanel.jinit_PropertiesJPanel()
        gridBagLayout_l.setConstraints(Self.propertiesJPanel_WorkAreaJPanel_t, gridBagConstraints_l)
        Self.innerJPanel_WorkAreaJPanel.add(Self.propertiesJPanel_WorkAreaJPanel_t)
        MyCanvasEventService_S.addListener(MyCanvasEventListener(Self))
    End Method
    

    Method getCanvasHashMap:HashMap()
        Local canvasJPanelHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        Local size:Int = Self.canvasJPanelList_WorkAreaJPanel.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.canvasJPanelList_WorkAreaJPanel.get(index))
            canvasJPanelHashMap.put(canvasJPanel_l.getTreeNode(), New JInteger.jinit_JInteger(index))
                index :+ 1
            Wend
        End If
        Return canvasJPanelHashMap
    End Method
    

    Method play()
        Self.isPlaying_WorkAreaJPanel_f = True
    End Method
    

    Method stop()
        Self.isPlaying_WorkAreaJPanel_f = False
    End Method
    

    Method isPlaying:Int()
        Return Self.isPlaying_WorkAreaJPanel_f
    End Method
    

    Method getName:String()
        Return Self.name_WorkAreaJPanel
    End Method
    

    Method setName(value:String)
        Self.name_WorkAreaJPanel = value
    End Method
    

    Method disableCanvas()
        Self.canvasHolderJPanel_WorkAreaJPanel.removeAll()
    End Method
    

    Method enableCanvas()
        Self.canvasHolderJPanel_WorkAreaJPanel.add(Component(Self.getCurrentFrame()))
    End Method
    

    Method deselect()
        Super.setVisible(False)
    End Method
    

    Method select_()
        Super.setVisible(True)
        If Self.canvasHolderJPanel_WorkAreaJPanel.getComponentCount() = 1 Then
            Local component_l:Component = Self.canvasHolderJPanel_WorkAreaJPanel.getComponent(0)
            If component_l <> Null Then
                component_l.repaint()
            End If
        End If
    End Method
    

    Method changeZoom(factor:Int)
        Local size:Int = Self.canvasJPanelList_WorkAreaJPanel.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.canvasJPanelList_WorkAreaJPanel.get(index))
            canvasJPanel_l.getGrid().setZoom(canvasJPanel_l.getGrid().getZoom() + factor)
                index :+ 1
            Wend
        End If
    End Method
    

    Method getCurrentFrame:CanvasJPanel()
        Return CanvasJPanel(Self.canvasJPanelList_WorkAreaJPanel.get(Self.selectedFrame_WorkAreaJPanel))
    End Method
    

    Method initDuplicate(newCanvasJPanel:CanvasJPanel)
        If newCanvasJPanel <> Null Then
            Self.canvasJPanelList_WorkAreaJPanel.add(newCanvasJPanel)
            Self.select_(Self.canvasJPanelList_WorkAreaJPanel.size() - 1)
        End If
    End Method
    

    Method duplicate(treeNode:MutableTreeNode)
        Local canvasJPanelHashMap:HashMap = Self.getCanvasHashMap()
        If canvasJPanelHashMap.containsKey(treeNode) Then
            Local frameInteger:JInteger = JInteger(canvasJPanelHashMap.get(treeNode))
            Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.canvasJPanelList_WorkAreaJPanel.get(frameInteger.intValue()))
            Self.initDuplicate(canvasJPanel_l.duplicate())
        End If
    End Method
    

    Method autoRotate(increments:Int, totalAngle:Int)
        Local incrementAngle:Int = (totalAngle / increments)
        If 1 Then
            Local index:Int = 1
            #jl4
            While index < increments
            Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.getCurrentFrame())
            Local newCanvasJPanel:CanvasJPanel = canvasJPanel_l.duplicate()
            newCanvasJPanel.setAngle(incrementAngle * index)
            Self.initDuplicate(newCanvasJPanel)
                index :+ 1
            Wend
        End If
    End Method
    

    Method explodeAll()
        Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.getCurrentFrame())
        canvasJPanel_l.explodeAll()
    End Method
    

    Method autoExplode(numberOfFrames:Int, explodeType:Int)
        If 1 Then
            Local index:Int = 1
            #jl5
            While index < numberOfFrames
            Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.getCurrentFrame())
            Local newCanvasJPanel:CanvasJPanel = canvasJPanel_l.duplicate()
            newCanvasJPanel.explode(index + 1, explodeType)
            Self.initDuplicate(newCanvasJPanel)
                index :+ 1
            Wend
        End If
    End Method
    

    Method autoMirror()
        Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.getCurrentFrame())
        Local newCanvasJPanel:CanvasJPanel = canvasJPanel_l.duplicate()
        newCanvasJPanel.mirror()
        Self.initDuplicate(newCanvasJPanel)
    End Method
    

    Method select_(index:Int)
        If index < Self.canvasJPanelList_WorkAreaJPanel.size() Then
            Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.canvasJPanelList_WorkAreaJPanel.get(index))
            If canvasJPanel_l <> Null Then
                Self.canvasHolderJPanel_WorkAreaJPanel.removeAll()
                Self.canvasHolderJPanel_WorkAreaJPanel.add(canvasJPanel_l)
                Self.selectedFrame_WorkAreaJPanel = index
                canvasJPanel_l.changed()
                Self.canvasHolderJPanel_WorkAreaJPanel.repaint()
                canvasJPanel_l.repaint()
            End If
        End If
    End Method
    

    Method select_(treeNode:MutableTreeNode)
        Local canvasJPanelHashMap:HashMap = Self.getCanvasHashMap()
        Local frameInteger:JInteger = JInteger(canvasJPanelHashMap.get(treeNode))
        If frameInteger <> Null Then
            Self.select_(frameInteger.intValue())
        End If
    End Method
    

    Method toDocument:Document()
        WorkAreaJPanel_S.jc().document_t = DomHelper_S.getInstance().createDocument()
        Local workAreaNode:Node = WorkAreaJPanel_S.jc().document_t.createElement(WorkAreaDom_S.jc().WORKAREA)
        Local nameNode:Node = WorkAreaJPanel_S.jc().document_t.createElement(WorkAreaDom_S.jc().NAME)
        Local nameTextNode:Node = WorkAreaJPanel_S.jc().document_t.createTextNode(Self.name_WorkAreaJPanel)
        nameNode.appendChild(nameTextNode)
        Local framesNode:Node = WorkAreaJPanel_S.jc().document_t.createElement(WorkAreaDom_S.jc().FRAMES)
        Local size:Int = Self.canvasJPanelList_WorkAreaJPanel.size()
        If 1 Then
            Local index:Int = 0
            #jl6
            While index < size
            Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.canvasJPanelList_WorkAreaJPanel.get(index))
            framesNode.appendChild(canvasJPanel_l.toDom())
                index :+ 1
            Wend
        End If
        workAreaNode.appendChild(nameNode)
        workAreaNode.appendChild(framesNode)
        WorkAreaJPanel_S.jc().document_t.appendChild(workAreaNode)
        Return WorkAreaJPanel_S.jc().document_t
    End Method
    

    Method initComponents()
        Self.innerJPanel_WorkAreaJPanel = New JPanel.jinit_JPanel()
        Self.setLayout(New GridLayout.jinit_GridLayout(1, 1))
        Self.innerJPanel_WorkAreaJPanel.addKeyListener(New WorkAreaJPanel_j1.jinit_WorkAreaJPanel_j1(Self))
        Self.add(Self.innerJPanel_WorkAreaJPanel)
    End Method
    

    Method innerJPanelKeyReleased(evt:KeyEvent)
        StatusFactory_S.getInstance().setStatus("Key Pressed1")
    End Method
    

    Method innerJPanelKeyPressed(evt:KeyEvent)
        StatusFactory_S.getInstance().setStatus("Key Pressed2")
    End Method
    

    Method innerJPanelKeyTyped(evt:KeyEvent)
        StatusFactory_S.getInstance().setStatus("Key Pressed3")
    End Method
    

    Method keyPressed(keyEvent_l:KeyEvent)
        Self.getCurrentFrame().keyPressed(keyEvent_l)
    End Method
    

    Method keyReleased(keyEvent_l:KeyEvent)
    End Method
    

    Method keyTyped(keyEvent_l:KeyEvent)
    End Method
    

    Method delete_(evt:MyCanvasEvent)
        Local canvasJPanelHashMap:HashMap = Self.getCanvasHashMap()
        If canvasJPanelHashMap.containsKey(evt.getTreeNode()) Then
            Self.canvasHolderJPanel_WorkAreaJPanel.removeAll()
            Local frameInt:JInteger = JInteger(canvasJPanelHashMap.get(evt.getTreeNode()))
            Self.canvasJPanelList_WorkAreaJPanel.remove(frameInt.intValue())
            Self.select_(frameInt.intValue())
        End If
    End Method
    

    Method duplicate(evt:MyCanvasEvent)
        Self.duplicate(evt.getTreeNode())
    End Method
    

    Method select_(evt:MyCanvasEvent)
        Self.select_(evt.getTreeNode())
        StatusFactory_S.getInstance().setStatus("Frame Selected")
    End Method
    

    Method rotate(evt:MyCanvasEvent)
        Local canvasJPanelHashMap:HashMap = Self.getCanvasHashMap()
        Local treeNode:MutableTreeNode = evt.getTreeNode()
        Local frameInt:JInteger = JInteger(canvasJPanelHashMap.get(evt.getTreeNode()))
        Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.canvasJPanelList_WorkAreaJPanel.get(frameInt.intValue()))
        If canvasJPanel_l <> Null Then
            canvasJPanel_l.addAngle(evt.getAngle())
            Self.select_(frameInt.intValue())
        End If
        StatusFactory_S.getInstance().setStatus("Canvas Rotated")
    End Method
    

    Method explode(evt:MyCanvasEvent)
        Self.explodeAll()
    End Method
    

    Method autoExplode(evt:MyCanvasEvent)
        Self.autoExplode(10, 0)
    End Method
    

    Method center()
        Local canvasJPanel_l:CanvasJPanel = CanvasJPanel(Self.getCurrentFrame())
        canvasJPanel_l.center()
    End Method
    

    Method center(evt:MyCanvasEvent)
        Self.center()
    End Method
    

    Method run()
        Try
            #jl7
            While jr_true
                If Self.isPlaying() Then
                    Local size:Int = Self.canvasJPanelList_WorkAreaJPanel.size()
                    If 1 Then
                        Local index:Int = 0
                        #jl8
                        While index < size
                        If (Not Self.isPlaying()) Then
                            Exit jl8
                        End If
                        Self.select_(index)
                        Thread_S.sleep(100)
                            index :+ 1
                        Wend
                    End If
                Else
                    Thread_S.sleep(500)
                End If
                Thread_S.sleep(250)
            Wend
        Catch e:Exception
        End Try
    End Method
End Type

Type WorkAreaJPanel_S
    Global jinst:WorkAreaJPanel_S
    Field document_t:Document

    Function jc:WorkAreaJPanel_S()
        If jinst = Null Then
            jinst = New WorkAreaJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getDocument:Document()
        Return WorkAreaJPanel_S.jc().document_t
    End Function
End Type

Type WorkAreaJPanel_j1 Extends KeyAdapter
    Field jouter:WorkAreaJPanel

    Method jinit_WorkAreaJPanel_j1:WorkAreaJPanel_j1(jouter:WorkAreaJPanel)
        Self.jouter = jouter
        Self.jinit_KeyAdapter()
        Return Self
    End Method


            Method keyTyped(evt:KeyEvent)
                Self.jouter.innerJPanelKeyTyped(evt)
            End Method


            Method keyPressed(evt:KeyEvent)
                Self.jouter.innerJPanelKeyPressed(evt)
            End Method


            Method keyReleased(evt:KeyEvent)
                Self.jouter.innerJPanelKeyReleased(evt)
            End Method
End Type

