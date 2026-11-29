' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.command
' juses Command StringUtil

Type MyCommandsFactory Extends JObject
    Field NO_COMMAND:Command
    Field GAUGE_CHANGE:Command
    Field SET_DISPLAYABLE:Command
    Field PAUSE_COMMAND:Command
    Field RESUME_COMMAND:Command

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MyCommandsFactory()
        Self.NO_COMMAND = New Command.jinit_Command(StringUtil_S.getInstance().EMPTY_STRING, StringUtil_S.getInstance().EMPTY_STRING, -1, -1)
        Self.GAUGE_CHANGE = New Command.jinit_Command("GAUGE_CHANGE", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().ITEM, 1)
        Self.SET_DISPLAYABLE = New Command.jinit_Command("Display", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 2)
        Self.PAUSE_COMMAND = New Command.jinit_Command("Pause", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 0)
        Self.RESUME_COMMAND = New Command.jinit_Command("Resume", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 0)
    End Method
    

    Method jinit_MyCommandsFactory:MyCommandsFactory()
        Self.jfields_MyCommandsFactory()
        Return Self
    End Method
End Type

Type MyCommandsFactory_S
    Global jinst:MyCommandsFactory_S
    Field instance:MyCommandsFactory

    Function jc:MyCommandsFactory_S()
        If jinst = Null Then
            jinst = New MyCommandsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MyCommandsFactory.jinit_MyCommandsFactory()
    End Method
    

    Function getInstance:MyCommandsFactory()
        Return MyCommandsFactory_S.jc().instance
    End Function
End Type

