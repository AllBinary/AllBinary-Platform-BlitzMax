' Generated Code Do Not Modify
' package javax.microedition.lcdui
' juses Canvas RuntimeException Stack Command CommandListener Exception Graphics

Type NullCanvas Extends Canvas
    

    Method jinit_NullCanvas:NullCanvas()
        Self.jinit_Canvas()
        Return Self
    End Method
    

    Method setFullScreenMode(mode:Int)
    End Method
    

    Method sizeChanged(w:Int, h:Int)
    End Method
    

    Method getCommandStack:Stack()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isCommand:Int(command_l:Command)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method addCommand(command_l:Command)
    End Method
    

    Method removeCommand(command_l:Command)
    End Method
    

    Method removeAllCommands()
    End Method
    

    Method setCommandListener(l:CommandListener)
    End Method
    

    Method getCustomCommandListener:CommandListener()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isPaused:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method removePauseCommand()
    End Method
    

    Method pause()
    End Method
    

    Method unPause()
    End Method
    

    Method process()
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method destroy()
    End Method
    

    Method setPaused(isPaused:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method pointerDragged(x:Int, y:Int)
    End Method
    

    Method pointerPressed(x:Int, y:Int)
    End Method
    

    Method pointerReleased(x:Int, y:Int)
    End Method
End Type

Type NullCanvas_S
    Global jinst:NullCanvas_S
    Field NULL_CANVAS:NullCanvas

    Function jc:NullCanvas_S()
        If jinst = Null Then
            jinst = New NullCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_CANVAS = New NullCanvas.jinit_NullCanvas()
    End Method
End Type

