' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexPaintable MultipleScrollSelectionHorizontalForm Graphics ABCustomItem Exception

Type MultipleScrollSelectionFormVerticalPaintable Extends ItemIndexPaintable
    Field multipleScrollSelectionForm_MultipleScrollSelectionFormVerticalPaintable:MultipleScrollSelectionHorizontalForm
    

    Method jinit_MultipleScrollSelectionFormVerticalPaintable:MultipleScrollSelectionFormVerticalPaintable(multipleScrollSelectionForm:MultipleScrollSelectionHorizontalForm)
        Self.jinit_ItemIndexPaintable()
        Self.multipleScrollSelectionForm_MultipleScrollSelectionFormVerticalPaintable = multipleScrollSelectionForm
        Return Self
    End Method
    

    Method paint:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.multipleScrollSelectionForm_MultipleScrollSelectionFormVerticalPaintable.paintVertical(graphics_l, index, item, dx, dy)
    End Method
End Type

Type MultipleScrollSelectionFormVerticalPaintable_S
    Global jinst:MultipleScrollSelectionFormVerticalPaintable_S

    Function jc:MultipleScrollSelectionFormVerticalPaintable_S()
        If jinst = Null Then
            jinst = New MultipleScrollSelectionFormVerticalPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

