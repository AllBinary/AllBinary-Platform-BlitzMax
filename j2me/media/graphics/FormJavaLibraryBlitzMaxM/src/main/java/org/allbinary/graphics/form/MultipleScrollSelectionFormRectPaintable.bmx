' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses Paintable MultipleScrollSelectionHorizontalForm Graphics

Type MultipleScrollSelectionFormRectPaintable Extends Paintable
    Field multipleScrollSelectionForm_MultipleScrollSelectionFormRectPaintable:MultipleScrollSelectionHorizontalForm
    

    Method jinit_MultipleScrollSelectionFormRectPaintable:MultipleScrollSelectionFormRectPaintable(multipleScrollSelectionForm:MultipleScrollSelectionHorizontalForm)
        Self.jinit_Paintable()
        Self.multipleScrollSelectionForm_MultipleScrollSelectionFormRectPaintable = multipleScrollSelectionForm
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.multipleScrollSelectionForm_MultipleScrollSelectionFormRectPaintable.fillRect(graphics_l)
    End Method
End Type

Type MultipleScrollSelectionFormRectPaintable_S
    Global jinst:MultipleScrollSelectionFormRectPaintable_S

    Function jc:MultipleScrollSelectionFormRectPaintable_S()
        If jinst = Null Then
            jinst = New MultipleScrollSelectionFormRectPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

