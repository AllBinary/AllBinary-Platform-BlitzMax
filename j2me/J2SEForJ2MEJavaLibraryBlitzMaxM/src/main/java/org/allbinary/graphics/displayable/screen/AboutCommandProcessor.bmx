' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.screen
' juses CommandListener Command Canvas

Type AboutCommandProcessor Extends JObject

    Method jinit_AboutCommandProcessor:AboutCommandProcessor()
        Return Self
    End Method
    

    Method process(midletCommandListener:CommandListener, command_l:Command, canvas_l:Canvas)
        midletCommandListener.commandAction(command_l, canvas_l)
    End Method
End Type

Type AboutCommandProcessor_S
    Global jinst:AboutCommandProcessor_S
    Field instance:AboutCommandProcessor

    Function jc:AboutCommandProcessor_S()
        If jinst = Null Then
            jinst = New AboutCommandProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AboutCommandProcessor.jinit_AboutCommandProcessor()
    End Method
    

    Function getInstance:AboutCommandProcessor()
        Return AboutCommandProcessor_S.jc().instance
    End Function
End Type

