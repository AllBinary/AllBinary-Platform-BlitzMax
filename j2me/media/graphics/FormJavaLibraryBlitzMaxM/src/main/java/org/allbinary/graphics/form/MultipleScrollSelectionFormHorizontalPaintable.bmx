' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexPaintable MultipleScrollSelectionHorizontalForm Graphics ABCustomItem Exception

Type MultipleScrollSelectionFormHorizontalPaintable Extends ItemIndexPaintable
    Field multipleScrollSelectionForm_MultipleScrollSelectionFormHorizontalPaintable:MultipleScrollSelectionHorizontalForm
    

    Method jinit_MultipleScrollSelectionFormHorizontalPaintable:MultipleScrollSelectionFormHorizontalPaintable(multipleScrollSelectionForm:MultipleScrollSelectionHorizontalForm)
        Self.jinit_ItemIndexPaintable()
        Self.multipleScrollSelectionForm_MultipleScrollSelectionFormHorizontalPaintable = multipleScrollSelectionForm
        Return Self
    End Method
    

    Method paint:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.multipleScrollSelectionForm_MultipleScrollSelectionFormHorizontalPaintable.paintHorizontal(graphics_l, index, item, dx, dy)
    End Method
End Type

Type MultipleScrollSelectionFormHorizontalPaintable_S
    Global jinst:MultipleScrollSelectionFormHorizontalPaintable_S

    Function jc:MultipleScrollSelectionFormHorizontalPaintable_S()
        If jinst = Null Then
            jinst = New MultipleScrollSelectionFormHorizontalPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

