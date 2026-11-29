' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
' juses JPanel JTreeInterface LogUtil CommonStrings DefaultMutableTreeNode GenericProfileActionScript DefaultTreeModel JTree JScrollPane GridLayout Dimension MouseAdapter MouseEvent TreePath CustomTreeNodeInterface JPopupMenu JComponent

Type GenericProfileActionScriptJPanel Extends JPanel Implements JTreeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_GenericProfileActionScriptJPanel_t:CommonStrings
    Field defaultMutableTreeNode_GenericProfileActionScriptJPanel_t:DefaultMutableTreeNode
    Field genericProfileActionScript_GenericProfileActionScriptJPanel_t:GenericProfileActionScript
    Field actionScriptJTree_GenericProfileActionScriptJPanel:JTree
    Field jScrollPane1_GenericProfileActionScriptJPanel:JScrollPane

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericProfileActionScriptJPanel()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_GenericProfileActionScriptJPanel_t = CommonStrings_S.getInstance()
        Self.defaultMutableTreeNode_GenericProfileActionScriptJPanel_t = New DefaultMutableTreeNode.jinit_DefaultMutableTreeNode("Root")
    End Method
    

    Method jinit_GenericProfileActionScriptJPanel:GenericProfileActionScriptJPanel()
        Self.jinit_JPanel()
        Self.jfields_GenericProfileActionScriptJPanel()
        Self.logUtil_t.putF(Self.commonStrings_GenericProfileActionScriptJPanel_t.START, Self, Self.commonStrings_GenericProfileActionScriptJPanel_t.CONSTRUCTOR)
        Self.initComponents()
        Return Self
    End Method
    

    Method updateJTree()
        Local defaultTreeModel_l:DefaultTreeModel = New DefaultTreeModel.jinit_DefaultTreeModel(Self.getGenericProfileActionScript())
        Self.getActionScriptJTree().setModel(defaultTreeModel_l)
        Self.repaint()
        Self.logUtil_t.putF("Updated UI", Self, "updateJTree")
    End Method
    

    Method getGenericProfileActionScript:GenericProfileActionScript()
        Return Self.genericProfileActionScript_GenericProfileActionScriptJPanel_t
    End Method
    

    Method setGenericProfileActionScript(genericProfileActionScript_l:GenericProfileActionScript)
        Self.genericProfileActionScript_GenericProfileActionScriptJPanel_t = genericProfileActionScript_l
    End Method
    

    Method getActionScriptJTree:JTree()
        Return Self.actionScriptJTree_GenericProfileActionScriptJPanel
    End Method
    

    Method setActionScriptJTree(actionScriptJTree:JTree)
        Self.actionScriptJTree_GenericProfileActionScriptJPanel = actionScriptJTree
    End Method
    

    Method initComponents()
        Self.jScrollPane1_GenericProfileActionScriptJPanel = New JScrollPane.jinit_JScrollPane()
        Self.actionScriptJTree_GenericProfileActionScriptJPanel = New JTree.jinit_JTree()
        Self.setLayout(New GridLayout.jinit_GridLayout(1, 0))
        Self.actionScriptJTree_GenericProfileActionScriptJPanel.setPreferredSize(New Dimension.jinit_Dimension(500, 500))
        Self.actionScriptJTree_GenericProfileActionScriptJPanel.addMouseListener(New GenericProfileActionScriptJPanel_j1.jinit_GenericProfileActionScriptJPanel_j1(Self))
        Self.jScrollPane1_GenericProfileActionScriptJPanel.setViewportView(Self.actionScriptJTree_GenericProfileActionScriptJPanel)
        Self.add(Self.jScrollPane1_GenericProfileActionScriptJPanel)
    End Method
    

    Method actionScriptJTreeMouseReleased(evt:MouseEvent)
        Local button:Int = evt.getButton()
        If button = MouseEvent_S.jc().BUTTON3 Then
            Local treePath_l:TreePath = Self.getActionScriptJTree().getSelectionPath()
            If treePath_l <> Null Then
                Local anyType:Object = treePath_l.getLastPathComponent()
                If (CustomTreeNodeInterface(anyType) <> Null) Then
                    Local customTreeNodeInterface_l:CustomTreeNodeInterface = CustomTreeNodeInterface(anyType)
                    Local jPopupMenu_l:JPopupMenu = customTreeNodeInterface_l.getJPopupMenu()
                    jPopupMenu_l.show(JComponent(evt.getSource()), evt.getX(), evt.getY())
                End If
            End If
        End If
    End Method
    

    Method actionScriptJTreeMouseClicked(evt:MouseEvent)
    End Method
End Type

Type GenericProfileActionScriptJPanel_S
    Global jinst:GenericProfileActionScriptJPanel_S

    Function jc:GenericProfileActionScriptJPanel_S()
        If jinst = Null Then
            jinst = New GenericProfileActionScriptJPanel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type GenericProfileActionScriptJPanel_j1 Extends MouseAdapter
    Field jouter:GenericProfileActionScriptJPanel

    Method jinit_GenericProfileActionScriptJPanel_j1:GenericProfileActionScriptJPanel_j1(jouter:GenericProfileActionScriptJPanel)
        Self.jouter = jouter
        Self.jinit_MouseAdapter()
        Return Self
    End Method


            Method mouseClicked(evt:MouseEvent)
                Self.jouter.actionScriptJTreeMouseClicked(evt)
            End Method


            Method mouseReleased(evt:MouseEvent)
                Self.jouter.actionScriptJTreeMouseReleased(evt)
            End Method
End Type

