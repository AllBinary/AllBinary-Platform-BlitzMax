' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.canvas
' juses

Type CanvasTreeLabel Extends JObject
    Field label_CanvasTreeLabel:String
    

    Method jinit_CanvasTreeLabel:CanvasTreeLabel(str:String)
        Self.label_CanvasTreeLabel = str
        Return Self
    End Method
    

    Method toString:String()
        Return Self.label_CanvasTreeLabel
    End Method
End Type

Type CanvasTreeLabel_S
    Global jinst:CanvasTreeLabel_S

    Function jc:CanvasTreeLabel_S()
        If jinst = Null Then
            jinst = New CanvasTreeLabel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

