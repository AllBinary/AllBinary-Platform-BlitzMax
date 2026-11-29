' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea
' juses JPanel LogUtil CommonStrings DefaultMutableTreeNode JTree BasicArrayList BasicArrayListD MutableTreeNode MouseAdapter MouseEvent TreePath MyGraphicItemEventService MyGraphicItemEvent MyGraphicItemEventSource Exception MyCanvasEventService MyCanvasEvent MyCanvasEventSource CanvasTreeLabel JPopupMenu JMenuItem JScrollPane PopupMenuListener PopupMenuEvent GridLayout

Type WorkAreaJTreeJPanel Extends JPanel
    Field logUtil_t:LogUtil
    Field commonStrings_WorkAreaJTreeJPanel_t:CommonStrings
    Field rootTreeNode_WorkAreaJTreeJPanel:DefaultMutableTreeNode
    Field workAreaJTree_WorkAreaJTreeJPanel:JTree
    Field highlightedBasicArrayList_WorkAreaJTreeJPanel:BasicArrayList
    Field copyJMenuItem_WorkAreaJTreeJPanel:JMenuItem
    Field deleteJMenuItem_WorkAreaJTreeJPanel:JMenuItem
    Field itemJPopupMenu_WorkAreaJTreeJPanel:JPopupMenu
    Field itemJScrollPane1_WorkAreaJTreeJPanel:JScrollPane
    Field rotateJMenuItem_WorkAreaJTreeJPanel:JMenuItem
    Field workAreaPropertiesJPanel_WorkAreaJTreeJPanel:JPanel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkAreaJTreeJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_WorkAreaJTreeJPanel_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_WorkAreaJTreeJPanel:WorkAreaJTreeJPanel(workAreaName:String)
        Self.jinit_JPanel()
        Self.jfields_WorkAreaJTreeJPanel()
        Self.initComponents()
        Self.rootTreeNode_WorkAreaJTreeJPanel = New DefaultMutableTreeNode.jinit_DefaultMutableTreeNode(workAreaName)
        Self.workAreaPropertiesJPanel_WorkAreaJTreeJPanel.removeAll()
        Self.updateTree()
        Self.highlightedBasicArrayList_WorkAreaJTreeJPanel = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method add(treeNode:MutableTreeNode)
        Self.rootTreeNode_WorkAreaJTreeJPanel.add(treeNode)
    End Method
    

    Method updateTree()
        Self.workAreaJTree_WorkAreaJTreeJPanel = New JTree.jinit_JTree(Self.rootTreeNode_WorkAreaJTreeJPanel)
        Self.workAreaJTree_WorkAreaJTreeJPanel.addMouseListener(New WorkAreaJTreeJPanel_j1.jinit_WorkAreaJTreeJPanel_j1(Self))
        Self.workAreaPropertiesJPanel_WorkAreaJTreeJPanel.removeAll()
        Self.workAreaPropertiesJPanel_WorkAreaJTreeJPanel.add(Self.workAreaJTree_WorkAreaJTreeJPanel)
    End Method
    

    Method getNode:BasicArrayList(treePathArray:TreePath[])
        Local basicArrayList_l:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        If treePathArray <> Null Then
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < treePathArray.Length
                basicArrayList_l.add(Self.getNode(treePathArray[index]))
                    index :+ 1
                Wend
            End If
        End If
        Return basicArrayList_l
    End Method
    

    Method getNode:DefaultMutableTreeNode(treePath_l:TreePath)
        If treePath_l <> Null Then
            Local obj:Object[] = treePath_l.getPath()
            If obj <> Null Then
                Local node:DefaultMutableTreeNode = DefaultMutableTreeNode(obj[obj.Length - 1])
                Return node
            End If
        End If
        Return Null
    End Method
    

    Method deselectAll()
        Local size:Int = Self.highlightedBasicArrayList_WorkAreaJTreeJPanel.size()
        Self.logUtil_t.putF("size: " + String(size), Self, "deselectAll")
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local node:DefaultMutableTreeNode = DefaultMutableTreeNode(Self.highlightedBasicArrayList_WorkAreaJTreeJPanel.get(index))
            MyGraphicItemEventService_S.fire(New MyGraphicItemEvent.jinit_MyGraphicItemEvent(New MyGraphicItemEventSource.jinit_MyGraphicItemEventSource(MyGraphicItemEventService_S.jc().DESELECT, node)))
                index :+ 1
            Wend
        End If
        Self.highlightedBasicArrayList_WorkAreaJTreeJPanel.clear()
    End Method
    

    Method selectGraphicItem(node:DefaultMutableTreeNode)
        Self.highlightedBasicArrayList_WorkAreaJTreeJPanel.add(node)
        MyGraphicItemEventService_S.fire(New MyGraphicItemEvent.jinit_MyGraphicItemEvent(New MyGraphicItemEventSource.jinit_MyGraphicItemEventSource(MyGraphicItemEventService_S.jc().SELECT_, node)))
    End Method
    

    Method removeGraphicItem(node:DefaultMutableTreeNode)
        MyGraphicItemEventService_S.fire(New MyGraphicItemEvent.jinit_MyGraphicItemEvent(New MyGraphicItemEventSource.jinit_MyGraphicItemEventSource(MyGraphicItemEventService_S.jc().DELETE_, node)))
    End Method
    

    Method removeCanvas(node:DefaultMutableTreeNode)
        MyCanvasEventService_S.fire(New MyCanvasEvent.jinit_MyCanvasEvent(New MyCanvasEventSource.jinit_MyCanvasEventSource(MyCanvasEventService_S.jc().DELETE_, node)))
    End Method
    

    Method remove(treePath_l:TreePath)
        Local node:DefaultMutableTreeNode = Self.getNode(treePath_l)
        If node <> Null Then
            If (CanvasTreeLabel(node.getUserObject()) <> Null) Then
                Self.removeCanvas(node)
            Else
                Self.removeGraphicItem(node)
            End If
        End If
        Local parent:DefaultMutableTreeNode = DefaultMutableTreeNode(node.getParent())
        parent.remove(node)
    End Method
    

    Method copy()
        Local treePath_l:TreePath = Self.workAreaJTree_WorkAreaJTreeJPanel.getSelectionPath()
        Self.copy(treePath_l)
        Self.updateTree()
        Self.expand()
        Self.repaint()
    End Method
    

    Method copy(treePath_l:TreePath)
        Local node:DefaultMutableTreeNode = Self.getNode(treePath_l)
        If node <> Null Then
            If (CanvasTreeLabel(node.getUserObject()) <> Null) Then
                MyCanvasEventService_S.fire(New MyCanvasEvent.jinit_MyCanvasEvent(New MyCanvasEventSource.jinit_MyCanvasEventSource(MyCanvasEventService_S.jc().DUPLICATE, node)))
            Else
                MyGraphicItemEventService_S.fire(New MyGraphicItemEvent.jinit_MyGraphicItemEvent(New MyGraphicItemEventSource.jinit_MyGraphicItemEventSource(MyGraphicItemEventService_S.jc().DUPLICATE, node)))
            End If
        End If
    End Method
    

    Method rotate(treePath_l:TreePath, angle:Double)
        Local node:DefaultMutableTreeNode = Self.getNode(treePath_l)
        If node <> Null Then
            If (CanvasTreeLabel(node.getUserObject()) <> Null) Then
                MyCanvasEventService_S.fire(New MyCanvasEvent.jinit_MyCanvasEvent(New MyCanvasEventSource.jinit_MyCanvasEventSource(MyCanvasEventService_S.jc().ROTATE, angle, node)))
            Else
                MyGraphicItemEventService_S.fire(New MyGraphicItemEvent.jinit_MyGraphicItemEvent(New MyGraphicItemEventSource.jinit_MyGraphicItemEventSource(MyGraphicItemEventService_S.jc().ROTATE, angle, node)))
            End If
        End If
    End Method
    

    Method getRootTreeNode:MutableTreeNode()
        Return Self.rootTreeNode_WorkAreaJTreeJPanel
    End Method
    

    Method expand()
        Self.workAreaJTree_WorkAreaJTreeJPanel.expandRow(0)
        Self.workAreaJTree_WorkAreaJTreeJPanel.expandRow(1)
    End Method
    

    Method expand(treePath_l:TreePath)
        Self.workAreaJTree_WorkAreaJTreeJPanel.expandPath(treePath_l)
    End Method
    

    Method initComponents()
        Self.itemJPopupMenu_WorkAreaJTreeJPanel = New JPopupMenu.jinit_JPopupMenu()
        Self.deleteJMenuItem_WorkAreaJTreeJPanel = New JMenuItem.jinit_JMenuItem()
        Self.copyJMenuItem_WorkAreaJTreeJPanel = New JMenuItem.jinit_JMenuItem()
        Self.rotateJMenuItem_WorkAreaJTreeJPanel = New JMenuItem.jinit_JMenuItem()
        Self.itemJScrollPane1_WorkAreaJTreeJPanel = New JScrollPane.jinit_JScrollPane()
        Self.workAreaPropertiesJPanel_WorkAreaJTreeJPanel = New JPanel.jinit_JPanel()
        Self.itemJPopupMenu_WorkAreaJTreeJPanel.addPopupMenuListener(New WorkAreaJTreeJPanel_j2.jinit_WorkAreaJTreeJPanel_j2(Self))
        Self.deleteJMenuItem_WorkAreaJTreeJPanel.setText("Delete")
        Self.deleteJMenuItem_WorkAreaJTreeJPanel.addMouseListener(New WorkAreaJTreeJPanel_j3.jinit_WorkAreaJTreeJPanel_j3(Self))
        Self.itemJPopupMenu_WorkAreaJTreeJPanel.add(Self.deleteJMenuItem_WorkAreaJTreeJPanel)
        Self.copyJMenuItem_WorkAreaJTreeJPanel.setText("Copy")
        Self.copyJMenuItem_WorkAreaJTreeJPanel.addMouseListener(New WorkAreaJTreeJPanel_j4.jinit_WorkAreaJTreeJPanel_j4(Self))
        Self.itemJPopupMenu_WorkAreaJTreeJPanel.add(Self.copyJMenuItem_WorkAreaJTreeJPanel)
        Self.rotateJMenuItem_WorkAreaJTreeJPanel.setText("Rotate 45*")
        Self.rotateJMenuItem_WorkAreaJTreeJPanel.addMouseListener(New WorkAreaJTreeJPanel_j5.jinit_WorkAreaJTreeJPanel_j5(Self))
        Self.itemJPopupMenu_WorkAreaJTreeJPanel.add(Self.rotateJMenuItem_WorkAreaJTreeJPanel)
        Self.setLayout(New GridLayout.jinit_GridLayout(1, 1))
        Self.workAreaPropertiesJPanel_WorkAreaJTreeJPanel.addMouseListener(New WorkAreaJTreeJPanel_j6.jinit_WorkAreaJTreeJPanel_j6(Self))
        Self.workAreaPropertiesJPanel_WorkAreaJTreeJPanel.setLayout(New GridLayout.jinit_GridLayout(1, 0))
        Self.itemJScrollPane1_WorkAreaJTreeJPanel.setViewportView(Self.workAreaPropertiesJPanel_WorkAreaJTreeJPanel)
        Self.add(Self.itemJScrollPane1_WorkAreaJTreeJPanel)
    End Method
    

    Method rotateJMenuItemMousePressed(evt:MouseEvent)
        Try
            Local treePath_l:TreePath = Self.workAreaJTree_WorkAreaJTreeJPanel.getSelectionPath()
            Self.rotate(treePath_l, 45)
            Self.updateTree()
            Self.expand()
            Self.repaint()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_WorkAreaJTreeJPanel_t.EXCEPTION, Self, "rotateJMenuItemMousePressed", e)
        End Try
    End Method
    

    Method workAreaJTreeMousePressed(evt:MouseEvent)
        Try
            Local selectedTreePathArray:TreePath[] = Self.workAreaJTree_WorkAreaJTreeJPanel.getSelectionPaths()
            Local list:BasicArrayList = Self.getNode(selectedTreePathArray)
            If list.size() > 0 Then
                If (evt.getModifiers() & evt.BUTTON3_MASK) = evt.BUTTON3_MASK Then
                    If 1 Then
                        Local index:Int = 0
                        #jl3
                        While index < selectedTreePathArray.Length
                        Local defaultMutableTreeNode_l:DefaultMutableTreeNode = DefaultMutableTreeNode(list.get(index))
                        If (CanvasTreeLabel(defaultMutableTreeNode_l.getUserObject()) <> Null) Then
                            Self.itemJPopupMenu_WorkAreaJTreeJPanel.show(Self, evt.getX(), evt.getY())
                        Else
                            Self.itemJPopupMenu_WorkAreaJTreeJPanel.show(Self, evt.getX(), evt.getY())
                        End If
                            index :+ 1
                        Wend
                    End If
                End If
                If (evt.getModifiers() & evt.BUTTON1_MASK) = evt.BUTTON1_MASK Then
                    Self.deselectAll()
                    If 1 Then
                        Local index:Int = 0
                        #jl4
                        While index < selectedTreePathArray.Length
                        Local defaultMutableTreeNode_l:DefaultMutableTreeNode = DefaultMutableTreeNode(list.get(index))
                        If (CanvasTreeLabel(defaultMutableTreeNode_l.getUserObject()) <> Null) Then
                            MyCanvasEventService_S.fire(New MyCanvasEvent.jinit_MyCanvasEvent(New MyCanvasEventSource.jinit_MyCanvasEventSource(MyCanvasEventService_S.jc().SELECT_, defaultMutableTreeNode_l)))
                        Else
                            Self.selectGraphicItem(defaultMutableTreeNode_l)
                        End If
                            index :+ 1
                        Wend
                    End If
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_WorkAreaJTreeJPanel_t.EXCEPTION, Self, "workAreaJTreeMousePressed", e)
        End Try
    End Method
    

    Method itemJPopupMenuPopupMenuWillBecomeInvisible(evt:PopupMenuEvent)
    End Method
    

    Method itemJPopupMenuPopupMenuWillBecomeVisible(evt:PopupMenuEvent)
    End Method
    

    Method copyJMenuItemMousePressed(evt:MouseEvent)
        Try
            Self.copy()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_WorkAreaJTreeJPanel_t.EXCEPTION, Self, "copyJMenuItemMousePressed", e)
        End Try
    End Method
    

    Method deleteJMenuItemMousePressed(evt:MouseEvent)
        Try
            Local selectedTreePathArray:TreePath[] = Self.workAreaJTree_WorkAreaJTreeJPanel.getSelectionPaths()
            If 1 Then
                Local index:Int = 0
                #jl5
                While index < selectedTreePathArray.Length
                Local treePath_l:TreePath = selectedTreePathArray[index]
                Self.remove(treePath_l)
                Self.updateTree()
                Self.expand()
                Self.repaint()
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_WorkAreaJTreeJPanel_t.EXCEPTION, Self, "deleteJMenuItemMousePressed", e)
        End Try
    End Method
    

    Method workAreaPropertiesJPanelMousePressed(evt:MouseEvent)
    End Method
End Type

Type WorkAreaJTreeJPanel_S
    Global jinst:WorkAreaJTreeJPanel_S

    Function jc:WorkAreaJTreeJPanel_S()
        If jinst = Null Then
            jinst = New WorkAreaJTreeJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type WorkAreaJTreeJPanel_j1 Extends MouseAdapter
    Field jouter:WorkAreaJTreeJPanel

    Method jinit_WorkAreaJTreeJPanel_j1:WorkAreaJTreeJPanel_j1(jouter:WorkAreaJTreeJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.workAreaJTreeMousePressed(evt)
            End Method
End Type

Type WorkAreaJTreeJPanel_j2 Extends PopupMenuListener
    Field jouter:WorkAreaJTreeJPanel

    Method jinit_WorkAreaJTreeJPanel_j2:WorkAreaJTreeJPanel_j2(jouter:WorkAreaJTreeJPanel)
        Self.jouter = jouter
        Self.jinit_PopupMenuListener()
        Return Self
    End Method


            Method popupMenuCanceled(evt:PopupMenuEvent)
            End Method


            Method popupMenuWillBecomeInvisible(evt:PopupMenuEvent)
                Self.jouter.itemJPopupMenuPopupMenuWillBecomeInvisible(evt)
            End Method


            Method popupMenuWillBecomeVisible(evt:PopupMenuEvent)
                Self.jouter.itemJPopupMenuPopupMenuWillBecomeVisible(evt)
            End Method
End Type

Type WorkAreaJTreeJPanel_j3 Extends MouseAdapter
    Field jouter:WorkAreaJTreeJPanel

    Method jinit_WorkAreaJTreeJPanel_j3:WorkAreaJTreeJPanel_j3(jouter:WorkAreaJTreeJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.deleteJMenuItemMousePressed(evt)
            End Method
End Type

Type WorkAreaJTreeJPanel_j4 Extends MouseAdapter
    Field jouter:WorkAreaJTreeJPanel

    Method jinit_WorkAreaJTreeJPanel_j4:WorkAreaJTreeJPanel_j4(jouter:WorkAreaJTreeJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.copyJMenuItemMousePressed(evt)
            End Method
End Type

Type WorkAreaJTreeJPanel_j5 Extends MouseAdapter
    Field jouter:WorkAreaJTreeJPanel

    Method jinit_WorkAreaJTreeJPanel_j5:WorkAreaJTreeJPanel_j5(jouter:WorkAreaJTreeJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.rotateJMenuItemMousePressed(evt)
            End Method
End Type

Type WorkAreaJTreeJPanel_j6 Extends MouseAdapter
    Field jouter:WorkAreaJTreeJPanel

    Method jinit_WorkAreaJTreeJPanel_j6:WorkAreaJTreeJPanel_j6(jouter:WorkAreaJTreeJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mousePressed(evt:MouseEvent)
                Self.jouter.workAreaPropertiesJPanelMousePressed(evt)
            End Method
End Type

