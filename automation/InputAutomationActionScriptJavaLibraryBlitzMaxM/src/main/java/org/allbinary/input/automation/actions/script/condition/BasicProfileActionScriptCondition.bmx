' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses ProfileActionScriptItem ProfileActionScriptConditionInterface LogUtil BasicArrayList NodeList Node GenericProfileActionScriptConditionData GenericProfileActionScriptInputData GenericProfileActionScriptOutputData ProfileActionScriptOutputFactory ProfileActionScriptInputFactory ProfileActionScriptConditionFactory Exception BasicArrayListD JMenu JMenuItem ProfileActionScriptProcessorInterface ProfileActionScriptNodeInterface Document ImageActionScriptOutput MouseActionScriptInput KeyboardActionScriptInput TimeIntervalActionScriptCondition AlwaysActionScriptCondition ColorAtActionScriptCondition JTreeInterfaceFactory ActionEvent TreePath JLong StringMaker

Type BasicProfileActionScriptCondition Extends ProfileActionScriptItem Implements ProfileActionScriptConditionInterface
    ' logUtil is the field of ProfileActionScriptItem
    Field profileActionProcessorInterfaceVector_BasicProfileActionScriptCondition:BasicArrayList
    Field profileActionConditionInterfaceVector_BasicProfileActionScriptCondition:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicProfileActionScriptCondition()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicProfileActionScriptCondition:BasicProfileActionScriptCondition(label:String, node_l:Node)
        Self.jinit_ProfileActionScriptItem(label, node_l)
        Self.jfields_BasicProfileActionScriptCondition()
        Self.init()
        Local nodeList_l:NodeList = node_l.getChildNodes()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local actionItemNode:Node = nodeList_l.item(index)
            If actionItemNode.getNodeType() = Node_S.jc().ELEMENT_NODE Then
                If actionItemNode.getNodeName().compareTo(GenericProfileActionScriptConditionData_S.jc().NAME) = 0 Then
                    Self.addCondition(ProfileActionScriptConditionFactory_S.getInstance(actionItemNode))
                ElseIf actionItemNode.getNodeName().compareTo(GenericProfileActionScriptInputData_S.jc().NAME) = 0 Then
                    Self.addProcessor(ProfileActionScriptInputFactory_S.getInstance(actionItemNode))
                ElseIf actionItemNode.getNodeName().compareTo(GenericProfileActionScriptOutputData_S.jc().NAME) = 0 Then
                    Self.addProcessor(ProfileActionScriptOutputFactory_S.getInstance(actionItemNode))
                End If
            End If
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method addProcessorNodes(node_l:Node)
        Local nodeList_l:NodeList = node_l.getChildNodes()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < nodeList_l.getLength()
            Local processorActionItemNode:Node = nodeList_l.item(index)
            If processorActionItemNode.getNodeName().compareTo(GenericProfileActionScriptInputData_S.jc().NAME) = 0 Then
                Self.addProcessor(ProfileActionScriptInputFactory_S.getInstance(processorActionItemNode))
            ElseIf processorActionItemNode.getNodeName().compareTo(GenericProfileActionScriptOutputData_S.jc().NAME) = 0 Then
                Self.addProcessor(ProfileActionScriptOutputFactory_S.getInstance(processorActionItemNode))
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method jinit_BasicProfileActionScriptCondition:BasicProfileActionScriptCondition(label:String)
        Self.jinit_ProfileActionScriptItem(label)
        Self.jfields_BasicProfileActionScriptCondition()
        Self.init()
        Return Self
    End Method
    

    Method init()
        Self.setProfileActionProcessorInterfaceVector(New BasicArrayListD.jinit_BasicArrayListD())
        Self.setProfileActionConditionInterfaceVector(New BasicArrayListD.jinit_BasicArrayListD())
        Self.getJPopupMenu().add(Self.getConditionJPopupMenu())
        Self.getJPopupMenu().add(Self.getInputJPopupMenu())
        Self.getJPopupMenu().add(Self.getOutputJPopupMenu())
    End Method
    

    Method getConditionJPopupMenu:JMenu()
        Local jMenu_l:JMenu = New JMenu.jinit_JMenu(ProfileActionScriptItem_S.jc().NEW_CONDITION)
        Local jMenuItemColorAt:JMenuItem = New JMenuItem.jinit_JMenuItem(ProfileActionScriptItem_S.jc().NEW_COLOR_AT)
        Local jMenuItemAlways:JMenuItem = New JMenuItem.jinit_JMenuItem(ProfileActionScriptItem_S.jc().NEW_ALWAYS)
        Local jMenuItemTimeInterval:JMenuItem = New JMenuItem.jinit_JMenuItem(ProfileActionScriptItem_S.jc().NEW_TIME_INTERVAL)
        jMenuItemColorAt.addActionListener(Self)
        jMenuItemAlways.addActionListener(Self)
        jMenuItemTimeInterval.addActionListener(Self)
        jMenu_l.add(jMenuItemColorAt)
        jMenu_l.add(jMenuItemAlways)
        jMenu_l.add(jMenuItemTimeInterval)
        Return jMenu_l
    End Method
    

    Method getInputJPopupMenu:JMenu()
        Local jMenu_l:JMenu = New JMenu.jinit_JMenu(ProfileActionScriptItem_S.jc().NEW_INPUT)
        Local jMenuItemKey:JMenuItem = New JMenuItem.jinit_JMenuItem(ProfileActionScriptItem_S.jc().NEW_KEY_INPUT)
        Local jMenuItemMouse:JMenuItem = New JMenuItem.jinit_JMenuItem(ProfileActionScriptItem_S.jc().NEW_MOUSE_INPUT)
        Local jMenuItemJoystick:JMenuItem = New JMenuItem.jinit_JMenuItem(ProfileActionScriptItem_S.jc().NEW_JOYSTICK_INPUT)
        jMenuItemKey.addActionListener(Self)
        jMenuItemMouse.addActionListener(Self)
        jMenuItemJoystick.addActionListener(Self)
        jMenu_l.add(jMenuItemKey)
        jMenu_l.add(jMenuItemMouse)
        jMenu_l.add(jMenuItemJoystick)
        Return jMenu_l
    End Method
    

    Method getOutputJPopupMenu:JMenu()
        Local jMenu_l:JMenu = New JMenu.jinit_JMenu(ProfileActionScriptItem_S.jc().NEW_OUTPUT)
        Local jMenuItemImage:JMenuItem = New JMenuItem.jinit_JMenuItem(ProfileActionScriptItem_S.jc().NEW_IMAGE_OUTPUT)
        jMenuItemImage.addActionListener(Self)
        jMenu_l.add(jMenuItemImage)
        Return jMenu_l
    End Method
    

    Method addProcessor(profileActionProcessorInterface:ProfileActionScriptProcessorInterface)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "addInput")
        Self.getProfileActionProcessorInterfaceVector().add(profileActionProcessorInterface)
        Self.add(profileActionProcessorInterface)
    End Method
    

    Method removeProcessor(profileActionProcessorInterface:ProfileActionScriptProcessorInterface)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "removeInput")
        Self.getProfileActionProcessorInterfaceVector().remove(profileActionProcessorInterface)
        Self.remove(profileActionProcessorInterface)
    End Method
    

    Method removeCondition(profileActionScriptNodeInterface_l:ProfileActionScriptNodeInterface)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "removeCondition")
        Self.getProfileActionConditionInterfaceVector().remove(profileActionScriptNodeInterface_l)
        Self.remove(profileActionScriptNodeInterface_l)
    End Method
    

    Method addCondition(profileActionScriptNodeInterface_l:ProfileActionScriptNodeInterface)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "addCondition")
        Self.getProfileActionConditionInterfaceVector().add(profileActionScriptNodeInterface_l)
        Self.add(profileActionScriptNodeInterface_l)
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(GenericProfileActionScriptConditionData_S.jc().NAME)
        Local profileActionConditionInterfaceVector:BasicArrayList = Self.getProfileActionConditionInterfaceVector()
        Local size:Int = profileActionConditionInterfaceVector.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local profileActionConditionInterface:ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface(profileActionConditionInterfaceVector.get(index))
            node_l.appendChild(profileActionConditionInterface.toXmlNode(document_l))
                index :+ 1
            Wend
        End If
        Local profileActionProcessorInterfaceVector:BasicArrayList = Self.getProfileActionProcessorInterfaceVector()
        Local size2:Int = profileActionProcessorInterfaceVector.size()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size2
            Local profileActionProcessorInterface:ProfileActionScriptProcessorInterface = ProfileActionScriptProcessorInterface(profileActionProcessorInterfaceVector.get(index))
            node_l.appendChild(profileActionProcessorInterface.toXmlNode(document_l))
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
    

    Method getProfileActionConditionInterfaceVector:BasicArrayList()
        Return Self.profileActionConditionInterfaceVector_BasicProfileActionScriptCondition
    End Method
    

    Method setProfileActionConditionInterfaceVector(profileActionConditionInterfaceVector:BasicArrayList)
        Self.profileActionConditionInterfaceVector_BasicProfileActionScriptCondition = profileActionConditionInterfaceVector
    End Method
    

    Method actionPerformed(actionEvent_l:ActionEvent)
        Try
            Super.actionPerformed(actionEvent_l)
            If actionEvent_l.getActionCommand().compareTo(ProfileActionScriptItem_S.jc().DELETE_) = 0 Then
                If (ProfileActionScriptNodeInterface(Self.getParent()) <> Null) Then
                    Local profileActionScriptNodeInterface_l:ProfileActionScriptNodeInterface = ProfileActionScriptNodeInterface(Self.getParent())
                    profileActionScriptNodeInterface_l.removeCondition(Self)
                    JTreeInterfaceFactory_S.getInstance().getJTreeInterface().updateJTree()
                End If
            ElseIf actionEvent_l.getActionCommand().compareTo(ProfileActionScriptItem_S.jc().NEW_COLOR_AT) = 0 Then
                Self.addCondition(New ColorAtActionScriptCondition.jinit_ColorAtActionScriptCondition())
                Self.updateTree()
            ElseIf actionEvent_l.getActionCommand().compareTo(ProfileActionScriptItem_S.jc().NEW_ALWAYS) = 0 Then
                Self.addCondition(New AlwaysActionScriptCondition.jinit_AlwaysActionScriptCondition())
                Self.updateTree()
            ElseIf actionEvent_l.getActionCommand().compareTo(ProfileActionScriptItem_S.jc().NEW_TIME_INTERVAL) = 0 Then
                Self.addCondition(New TimeIntervalActionScriptCondition.jinit_TimeIntervalActionScriptCondition())
                Self.updateTree()
            ElseIf actionEvent_l.getActionCommand().compareTo(ProfileActionScriptItem_S.jc().NEW_KEY_INPUT) = 0 Then
                Self.addProcessor(New KeyboardActionScriptInput.jinit_KeyboardActionScriptInput())
                Self.updateTree()
            ElseIf actionEvent_l.getActionCommand().compareTo(ProfileActionScriptItem_S.jc().NEW_MOUSE_INPUT) = 0 Then
                Self.addProcessor(New MouseActionScriptInput.jinit_MouseActionScriptInput())
                Self.updateTree()
            ElseIf actionEvent_l.getActionCommand().compareTo(ProfileActionScriptItem_S.jc().NEW_IMAGE_OUTPUT) = 0 Then
                Self.addProcessor(New ImageActionScriptOutput.jinit_ImageActionScriptOutput())
                Self.updateTree()
            End If
        Catch e:Exception
            Self.logUtil_t.put("Error", Self, "actionPerformed", e)
        End Try
    End Method
    

    Method getProfileActionProcessorInterfaceVector:BasicArrayList()
        Return Self.profileActionProcessorInterfaceVector_BasicProfileActionScriptCondition
    End Method
    

    Method setProfileActionProcessorInterfaceVector(profileActionProcessorInterfaceVector:BasicArrayList)
        Self.profileActionProcessorInterfaceVector_BasicProfileActionScriptCondition = profileActionProcessorInterfaceVector
    End Method
    

    Method updateTree()
        JTreeInterfaceFactory_S.getInstance().getJTreeInterface().updateJTree()
        Local treePath_l:TreePath = New TreePath.jinit_TreePath(Self)
        JTreeInterfaceFactory_S.getInstance().getJTreeInterface().getActionScriptJTree().expandPath(treePath_l)
    End Method
    

    Method shouldProcess:Int(frame:JLong)
        Local profileActionConditionInterfaceVector:BasicArrayList = Self.getProfileActionConditionInterfaceVector()
        Local size:Int = profileActionConditionInterfaceVector.size()
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            Local profileActionScriptConditionInterface_l:ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface(profileActionConditionInterfaceVector.get(index))
            If (Not profileActionScriptConditionInterface_l.shouldProcess(frame)) Then
                Return False
            End If
                index :+ 1
            Wend
        End If
        Return True
    End Method
    

    Method process(frame:JLong)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Start - Processing ").appendint(Self.getProfileActionProcessorInterfaceVector().size()).append(" inputs").toString(), Self, Self.commonStrings_t.PROCESS)
        Local profileActionProcessorInterfaceVector:BasicArrayList = Self.getProfileActionProcessorInterfaceVector()
        Local size:Int = profileActionProcessorInterfaceVector.size()
        If 1 Then
            Local index:Int = 0
            #jl6
            While index < size
            Local profileActionScriptProcessorInterface_l:ProfileActionScriptProcessorInterface = ProfileActionScriptProcessorInterface(profileActionProcessorInterfaceVector.get(index))
            profileActionScriptProcessorInterface_l.process(frame)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type BasicProfileActionScriptCondition_S
    Global jinst:BasicProfileActionScriptCondition_S

    Function jc:BasicProfileActionScriptCondition_S()
        If jinst = Null Then
            jinst = New BasicProfileActionScriptCondition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

