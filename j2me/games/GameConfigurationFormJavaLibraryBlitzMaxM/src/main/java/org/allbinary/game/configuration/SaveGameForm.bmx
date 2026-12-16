' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses CommandForm CommandListener BasicColor Exception MIDPUtil JLong ABSystemWrapper TextField GameCommandsFactory

Type SaveGameForm Extends CommandForm
    Field meUtil_SaveGameForm:MIDPUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SaveGameForm()
        Self.meUtil_SaveGameForm = MIDPUtil_S.getInstance()
    End Method
    

    Method jinit_SaveGameForm:SaveGameForm(commandListener_l:CommandListener, title:String, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_CommandForm(commandListener_l, title, backgrounBasicColor, foregroundBasicColor)
        Self.jfields_SaveGameForm()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Local timeString:String = JLong_S.toString(ABSystemWrapper_S.getInstance().currentTimeMillis())
        Self.meUtil_SaveGameForm.appendItem(Self, New TextField.jinit_TextField("Name: ", timeString, 30, TextField_S.jc().ANY))
        Self.initCommands(commandListener_l)
        Return Self
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Local gameCommandsFactory_l:GameCommandsFactory = GameCommandsFactory_S.getInstance()
        Self.removeAllCommands()
        Self.addCommand(gameCommandsFactory_l.SAVE)
        Self.addCommand(gameCommandsFactory_l.CLOSE_AND_SHOW_GAME_CANVAS)
        Self.setCommandListener(cmdListener)
    End Method
End Type

Type SaveGameForm_S
    Global jinst:SaveGameForm_S
    Field FORM:CommandForm

    Function jc:SaveGameForm_S()
        If jinst = Null Then
            jinst = New SaveGameForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.FORM = CommandForm_S.getNullCommandForm()
    End Method
    

    Function createForm:CommandForm(commandListener_l:CommandListener, title:String, backgrounBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        SaveGameForm_S.jc().FORM = New SaveGameForm.jinit_SaveGameForm(commandListener_l, title, backgrounBasicColor, foregroundBasicColor)
        Return SaveGameForm_S.jc().FORM
    End Function
    

    Function getInstance:CommandForm()
        Return SaveGameForm_S.jc().FORM
    End Function
End Type

