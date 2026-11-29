' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexPaintable ScrollSelectionForm Graphics ABCustomItem Exception

Type ScrollSelectionFormTempHorizontalPaintable Extends ItemIndexPaintable
    Field scrollSelectionForm_ScrollSelectionFormTempHorizontalPaintable_t:ScrollSelectionForm
    

    Method jinit_ScrollSelectionFormTempHorizontalPaintable:ScrollSelectionFormTempHorizontalPaintable(scrollSelectionForm_l:ScrollSelectionForm)
        Self.jinit_ItemIndexPaintable()
        Self.scrollSelectionForm_ScrollSelectionFormTempHorizontalPaintable_t = scrollSelectionForm_l
        Return Self
    End Method
    

    Method paint:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.scrollSelectionForm_ScrollSelectionFormTempHorizontalPaintable_t.paintItemTempHorizontal(graphics_l, index, item, dx, dy)
    End Method
End Type

Type ScrollSelectionFormTempHorizontalPaintable_S
    Global jinst:ScrollSelectionFormTempHorizontalPaintable_S

    Function jc:ScrollSelectionFormTempHorizontalPaintable_S()
        If jinst = Null Then
            jinst = New ScrollSelectionFormTempHorizontalPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

