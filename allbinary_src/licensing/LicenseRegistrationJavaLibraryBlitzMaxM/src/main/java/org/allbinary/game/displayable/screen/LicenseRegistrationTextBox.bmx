' Generated Code Do Not Modify
' package org.allbinary.game.displayable.screen
' juses CustomTextBox LogUtil Command StringUtil SimpleTextPaintable BasicColorFactory Paintable NullPaintable TextField Font CommandListener BasicColor Exception GameCommandsFactory VirtualKeyboardEventHandler Graphics

Type LicenseRegistrationTextBox Extends CustomTextBox
    ' logUtil is the field of MyCanvas
    Field pleaseWaitPaintable_LicenseRegistrationTextBox:Paintable
    Field paintable_LicenseRegistrationTextBox_t:Paintable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LicenseRegistrationTextBox()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.pleaseWaitPaintable_LicenseRegistrationTextBox = New SimpleTextPaintable.jinit_SimpleTextPaintable(Self.commonStrings_t.PLEASE_WAIT, BasicColorFactory_S.getInstance().WHITE)
        Self.paintable_LicenseRegistrationTextBox_t = NullPaintable_S.getInstance()
    End Method
    

    Method jinit_LicenseRegistrationTextBox:LicenseRegistrationTextBox(cmdListener:CommandListener, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_CustomTextBox(cmdListener, "Enter Registration Code:", StringUtil_S.getInstance().EMPTY_STRING, 60, TextField_S.jc().ANY, Font_S.getDefaultFont(), backgrounBasicColor, foregroundBasicColor)
        Self.jfields_LicenseRegistrationTextBox()
        Return Self
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.removeAllCommands()
        Self.addCommand(GameCommandsFactory_S.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
        Self.addCommand(GameCommandsFactory_S.getInstance().TOGGLE_KEYBOARD)
        Self.addCommand(LicenseRegistrationTextBox_S.jc().SUBMIT_COMMAND)
        Self.setCommandListener(cmdListener)
    End Method
    

    Method open()
        Try
            Local virtualKeyboardEventHandler_l:VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_S.getInstance()
            virtualKeyboardEventHandler_l.fireEvent(virtualKeyboardEventHandler_l.SHOW_EVENT)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "open", e)
        End Try
        Super.open()
        Self.paintable_LicenseRegistrationTextBox_t = NullPaintable_S.getInstance()
        Self.repaint()
    End Method
    

    Method close()
        Try
            Local virtualKeyboardEventHandler_l:VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_S.getInstance()
            virtualKeyboardEventHandler_l.fireEvent(virtualKeyboardEventHandler_l.HIDE_EVENT)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "open", e)
        End Try
        Self.paintable_LicenseRegistrationTextBox_t = Self.pleaseWaitPaintable_LicenseRegistrationTextBox
        Self.repaint()
        Super.close()
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paint(graphics_l)
        Self.paintable_LicenseRegistrationTextBox_t.paint(graphics_l)
    End Method
    

    Method submit()
        Local commandListener_l:CommandListener = Self.getCustomCommandListener()
        commandListener_l.commandAction(LicenseRegistrationTextBox_S.jc().SUBMIT_COMMAND, Self)
    End Method
End Type

Type LicenseRegistrationTextBox_S
    Global jinst:LicenseRegistrationTextBox_S
    Field DISPLAY_COMMAND:Command
    Field SUBMIT_COMMAND:Command

    Function jc:LicenseRegistrationTextBox_S()
        If jinst = Null Then
            jinst = New LicenseRegistrationTextBox_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DISPLAY_COMMAND = New Command.jinit_Command("Register", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 3)
        Self.SUBMIT_COMMAND = New Command.jinit_Command("Submit", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 3)
    End Method
End Type

