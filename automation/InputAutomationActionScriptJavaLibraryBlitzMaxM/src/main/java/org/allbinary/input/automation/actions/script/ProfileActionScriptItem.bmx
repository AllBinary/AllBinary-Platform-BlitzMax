' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script
' juses DefaultMutableTreeNode ProfileActionScriptItemInterface ActionListener LogUtil CommonStrings JPopupMenu Node JMenuItem RuntimeException JLong Exception ActionEvent

Type ProfileActionScriptItem Extends DefaultMutableTreeNode Implements ProfileActionScriptItemInterface, ActionListener
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field jPopupMenu_ProfileActionScriptItem_t:JPopupMenu

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ProfileActionScriptItem()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ProfileActionScriptItem:ProfileActionScriptItem(label:String, node_l:Node)
        Self.jinit_DefaultMutableTreeNode(label)
        Self.jfields_ProfileActionScriptItem()
        Self.init()
        Self.logUtil_t.putF("Label: " + label, Self, Self.commonStrings_t.CONSTRUCTOR)
        Return Self
    End Method
    

    Method jinit_ProfileActionScriptItem:ProfileActionScriptItem(label:String)
        Self.jinit_DefaultMutableTreeNode(label)
        Self.jfields_ProfileActionScriptItem()
        Self.init()
        Self.logUtil_t.putF("Label: " + label, Self, Self.commonStrings_t.CONSTRUCTOR)
        Return Self
    End Method
    

    Method init()
        Self.setJPopupMenu(New JPopupMenu.jinit_JPopupMenu())
        Local jMenuItemEdit:JMenuItem = New JMenuItem.jinit_JMenuItem(ProfileActionScriptItem_S.jc().EDIT)
        Local jMenuItemDelete:JMenuItem = New JMenuItem.jinit_JMenuItem(ProfileActionScriptItem_S.jc().DELETE_)
        jMenuItemEdit.addActionListener(Self)
        jMenuItemDelete.addActionListener(Self)
        Self.getJPopupMenu().add(jMenuItemEdit)
        Self.getJPopupMenu().add(jMenuItemDelete)
    End Method
    

    Method process(frame:JLong)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getJPopupMenu:JPopupMenu()
        Return Self.jPopupMenu_ProfileActionScriptItem_t
    End Method
    

    Method showDialog()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method actionPerformed(actionEvent_l:ActionEvent)
        If actionEvent_l.getActionCommand().compareTo(ProfileActionScriptItem_S.jc().EDIT) = 0 Then
            Self.showDialog()
        End If
    End Method
    

    Method setJPopupMenu(jPopupMenu_l:JPopupMenu)
        Self.jPopupMenu_ProfileActionScriptItem_t = jPopupMenu_l
    End Method
End Type

Type ProfileActionScriptItem_S
    Global jinst:ProfileActionScriptItem_S
    Field EDIT:String
    Field DELETE_:String
    Field NEW_CONDITION:String
    Field NEW_INPUT:String
    Field NEW_OUTPUT:String
    Field NEW_COLOR_AT:String
    Field NEW_TIME_INTERVAL:String
    Field NEW_ALWAYS:String
    Field NEW_KEY_INPUT:String
    Field NEW_MOUSE_INPUT:String
    Field NEW_JOYSTICK_INPUT:String
    Field NEW_IMAGE_OUTPUT:String

    Function jc:ProfileActionScriptItem_S()
        If jinst = Null Then
            jinst = New ProfileActionScriptItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.EDIT = "Edit"
        Self.DELETE_ = "Delete"
        Self.NEW_CONDITION = "New Condition"
        Self.NEW_INPUT = "New Input"
        Self.NEW_OUTPUT = "New Output"
        Self.NEW_COLOR_AT = "Color At"
        Self.NEW_TIME_INTERVAL = "Time Interval"
        Self.NEW_ALWAYS = "Always On/Off"
        Self.NEW_KEY_INPUT = "Key"
        Self.NEW_MOUSE_INPUT = "Mouse"
        Self.NEW_JOYSTICK_INPUT = "Joystick"
        Self.NEW_IMAGE_OUTPUT = "Image"
    End Method
End Type

