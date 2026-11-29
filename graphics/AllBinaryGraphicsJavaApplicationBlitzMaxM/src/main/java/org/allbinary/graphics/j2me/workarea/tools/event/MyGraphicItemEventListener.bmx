' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools.event
' juses MyGraphicItemEvent Exception

Interface MyGraphicItemEventListener
    Method delete_(evt:MyGraphicItemEvent)
    Method duplicate(evt:MyGraphicItemEvent)
    Method rotate(evt:MyGraphicItemEvent)
    Method highlight(evt:MyGraphicItemEvent)
    Method deselect(evt:MyGraphicItemEvent)
End Interface

Type MyGraphicItemEventListener_S
    Global jinst:MyGraphicItemEventListener_S

    Function jc:MyGraphicItemEventListener_S()
        If jinst = Null Then
            jinst = New MyGraphicItemEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

