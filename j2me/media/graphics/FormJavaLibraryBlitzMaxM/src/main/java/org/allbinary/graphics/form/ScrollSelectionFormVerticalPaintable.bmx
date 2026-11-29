' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexPaintable ScrollSelectionForm Graphics ABCustomItem Exception

Type ScrollSelectionFormVerticalPaintable Extends ItemIndexPaintable
    Field scrollSelectionForm_ScrollSelectionFormVerticalPaintable_t:ScrollSelectionForm
    

    Method jinit_ScrollSelectionFormVerticalPaintable:ScrollSelectionFormVerticalPaintable(scrollSelectionForm_l:ScrollSelectionForm)
        Self.jinit_ItemIndexPaintable()
        Self.scrollSelectionForm_ScrollSelectionFormVerticalPaintable_t = scrollSelectionForm_l
        Return Self
    End Method
    

    Method paint:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.scrollSelectionForm_ScrollSelectionFormVerticalPaintable_t.paintItemVertical(graphics_l, index, item, dx, dy)
    End Method
End Type

Type ScrollSelectionFormVerticalPaintable_S
    Global jinst:ScrollSelectionFormVerticalPaintable_S

    Function jc:ScrollSelectionFormVerticalPaintable_S()
        If jinst = Null Then
            jinst = New ScrollSelectionFormVerticalPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

