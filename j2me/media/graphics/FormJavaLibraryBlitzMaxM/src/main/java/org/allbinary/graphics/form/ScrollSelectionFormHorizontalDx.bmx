' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexDx ScrollSelectionForm ABCustomItem Exception

Type ScrollSelectionFormHorizontalDx Extends ItemIndexDx
    Field scrollSelectionForm_ScrollSelectionFormHorizontalDx_t:ScrollSelectionForm
    

    Method jinit_ScrollSelectionFormHorizontalDx:ScrollSelectionFormHorizontalDx(scrollSelectionForm_l:ScrollSelectionForm)
        Self.jinit_ItemIndexDx()
        Self.scrollSelectionForm_ScrollSelectionFormHorizontalDx_t = scrollSelectionForm_l
        Return Self
    End Method
    

    Method getDx:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.scrollSelectionForm_ScrollSelectionFormHorizontalDx_t.getSelectedIndexForPointHorizontalDx(index, item, dx, dy)
    End Method
End Type

Type ScrollSelectionFormHorizontalDx_S
    Global jinst:ScrollSelectionFormHorizontalDx_S

    Function jc:ScrollSelectionFormHorizontalDx_S()
        If jinst = Null Then
            jinst = New ScrollSelectionFormHorizontalDx_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

