' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexPaintable ScrollSelectionForm Graphics ABCustomItem Exception

Type ScrollSelectionFormHorizontalPaintable Extends ItemIndexPaintable
    Field scrollSelectionForm_ScrollSelectionFormHorizontalPaintable_t:ScrollSelectionForm
    

    Method jinit_ScrollSelectionFormHorizontalPaintable:ScrollSelectionFormHorizontalPaintable(scrollSelectionForm_l:ScrollSelectionForm)
        Self.jinit_ItemIndexPaintable()
        Self.scrollSelectionForm_ScrollSelectionFormHorizontalPaintable_t = scrollSelectionForm_l
        Return Self
    End Method
    

    Method paint:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.scrollSelectionForm_ScrollSelectionFormHorizontalPaintable_t.paintItemHorizontal(graphics_l, index, item, dx, dy)
    End Method
End Type

Type ScrollSelectionFormHorizontalPaintable_S
    Global jinst:ScrollSelectionFormHorizontalPaintable_S

    Function jc:ScrollSelectionFormHorizontalPaintable_S()
        If jinst = Null Then
            jinst = New ScrollSelectionFormHorizontalPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

