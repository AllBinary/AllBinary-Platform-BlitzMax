' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses UpGameKeyEventHandler DownGameKeyEventHandler

Type GameEventHandlerUtil Extends JObject

    Method jinit_GameEventHandlerUtil:GameEventHandlerUtil()
        Return Self
    End Method
End Type

Type GameEventHandlerUtil_S
    Global jinst:GameEventHandlerUtil_S

    Function jc:GameEventHandlerUtil_S()
        If jinst = Null Then
            jinst = New GameEventHandlerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function removeAllListeners()
        UpGameKeyEventHandler_S.getInstance().removeAllListeners()
        DownGameKeyEventHandler_S.getInstance().removeAllListeners()
    End Function
End Type

