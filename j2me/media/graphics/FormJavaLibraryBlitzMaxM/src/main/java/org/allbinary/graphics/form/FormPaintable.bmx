' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses Paintable PaintableForm Graphics

Type FormPaintable Extends Paintable
    Field form_FormPaintable:PaintableForm
    

    Method jinit_FormPaintable:FormPaintable(form:PaintableForm)
        Self.jinit_Paintable()
        Self.form_FormPaintable = form
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.form_FormPaintable.paint(graphics_l)
    End Method
    

    Method getForm:PaintableForm()
        Return Self.form_FormPaintable
    End Method
End Type

Type FormPaintable_S
    Global jinst:FormPaintable_S

    Function jc:FormPaintable_S()
        If jinst = Null Then
            jinst = New FormPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

