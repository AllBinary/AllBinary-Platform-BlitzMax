' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses GameCommandsFactory AppletUtil J2MEUtil MyCanvas

Type CustomGameMenuUtil Extends JObject

    Method jinit_CustomGameMenuUtil:CustomGameMenuUtil()
        Return Self
    End Method
End Type

Type CustomGameMenuUtil_S
    Global jinst:CustomGameMenuUtil_S

    Function jc:CustomGameMenuUtil_S()
        If jinst = Null Then
            jinst = New CustomGameMenuUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function add(canvas:MyCanvas)
        Local gameCommandsFactory_l:GameCommandsFactory = GameCommandsFactory_S.getInstance()
        If AppletUtil_S.isAppletLoader(canvas) Then
        ElseIf J2MEUtil_S.isHTML() Then
        Else
            canvas.addCommand(gameCommandsFactory_l.EXIT_COMMAND)
        End If
    End Function
End Type

