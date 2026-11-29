' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexDx ScrollSelectionForm ABCustomItem Exception

Type ScrollSelectionFormVericalDx Extends ItemIndexDx
    Field scrollSelectionForm_ScrollSelectionFormVericalDx_t:ScrollSelectionForm
    

    Method jinit_ScrollSelectionFormVericalDx:ScrollSelectionFormVericalDx(scrollSelectionForm_l:ScrollSelectionForm)
        Self.jinit_ItemIndexDx()
        Self.scrollSelectionForm_ScrollSelectionFormVericalDx_t = scrollSelectionForm_l
        Return Self
    End Method
    

    Method getDx:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.scrollSelectionForm_ScrollSelectionFormVericalDx_t.getSelectedIndexForPointVerticalDx(index, item, dx, dy)
    End Method
End Type

Type ScrollSelectionFormVericalDx_S
    Global jinst:ScrollSelectionFormVericalDx_S

    Function jc:ScrollSelectionFormVericalDx_S()
        If jinst = Null Then
            jinst = New ScrollSelectionFormVericalDx_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

