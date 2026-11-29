' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses Paintable ProgressCanvas Graphics

Type ProgressPaintable Extends Paintable
    Field progressCanvas_ProgressPaintable_t:ProgressCanvas
    

    Method jinit_ProgressPaintable:ProgressPaintable(progressCanvas_l:ProgressCanvas)
        Self.jinit_Paintable()
        Self.progressCanvas_ProgressPaintable_t = progressCanvas_l
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.progressCanvas_ProgressPaintable_t.paint2(graphics_l)
    End Method
End Type

Type ProgressPaintable_S
    Global jinst:ProgressPaintable_S

    Function jc:ProgressPaintable_S()
        If jinst = Null Then
            jinst = New ProgressPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

