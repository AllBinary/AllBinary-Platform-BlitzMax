' Generated Code Do Not Modify
' package javax.microedition.lcdui
' juses CommandListener Command Displayable

Type NullCommandListener Extends JObject Implements CommandListener

    Method jinit_NullCommandListener:NullCommandListener()
        Return Self
    End Method
    

    Method commandAction(c:Command, d:Displayable)
    End Method
End Type

Type NullCommandListener_S
    Global jinst:NullCommandListener_S
    Field NULL_COMMAND_LISTENER:NullCommandListener

    Function jc:NullCommandListener_S()
        If jinst = Null Then
            jinst = New NullCommandListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_COMMAND_LISTENER = New NullCommandListener.jinit_NullCommandListener()
    End Method
End Type

