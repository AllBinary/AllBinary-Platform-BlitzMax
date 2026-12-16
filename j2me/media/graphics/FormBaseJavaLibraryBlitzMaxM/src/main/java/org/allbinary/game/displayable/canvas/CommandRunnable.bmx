' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Runnable LogUtil CommonStrings CommandFormInputProcessor Command MyCanvas CommandListener Exception

Type CommandRunnable Extends JObject Implements Runnable
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field commandFormInputProcessor_CommandRunnable_t:CommandFormInputProcessor
    Field command_CommandRunnable_t:Command

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommandRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_CommandRunnable:CommandRunnable(commandFormInputProcessor_l:CommandFormInputProcessor, command_l:Command)
        Self.jfields_CommandRunnable()
        Self.commandFormInputProcessor_CommandRunnable_t = commandFormInputProcessor_l
        Self.command_CommandRunnable_t = command_l
        Return Self
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START_RUNNABLE, Self, Self.commonStrings_t.RUN)
            Local canvas:MyCanvas = Self.commandFormInputProcessor_CommandRunnable_t.getCanvas()
            Local commandListener_l:CommandListener = canvas.getCustomCommandListener()
            commandListener_l.commandAction(Self.command_CommandRunnable_t, canvas)
            Self.logUtil_t.putF(Self.commonStrings_t.END_RUNNABLE, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type CommandRunnable_S
    Global jinst:CommandRunnable_S

    Function jc:CommandRunnable_S()
        If jinst = Null Then
            jinst = New CommandRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

