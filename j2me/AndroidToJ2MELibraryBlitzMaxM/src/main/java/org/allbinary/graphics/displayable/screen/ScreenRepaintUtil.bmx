' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.screen
' juses Canvas Displayable

Type ScreenRepaintUtil Extends JObject

    Method jinit_ScreenRepaintUtil:ScreenRepaintUtil()
        Return Self
    End Method
End Type

Type ScreenRepaintUtil_S
    Global jinst:ScreenRepaintUtil_S

    Function jc:ScreenRepaintUtil_S()
        If jinst = Null Then
            jinst = New ScreenRepaintUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function repaint(displayable_l:Displayable)
        Local canvas_l:Canvas = Canvas(displayable_l)
        canvas_l.repaint()
    End Function
End Type

