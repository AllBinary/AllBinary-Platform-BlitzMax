' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexDx ScrollSelectionForm ABCustomItem Exception

Type ScrollSelectionFormTempHorizontalDx Extends ItemIndexDx
    Field scrollSelectionForm_ScrollSelectionFormTempHorizontalDx_t:ScrollSelectionForm
    

    Method jinit_ScrollSelectionFormTempHorizontalDx:ScrollSelectionFormTempHorizontalDx(scrollSelectionForm_l:ScrollSelectionForm)
        Self.jinit_ItemIndexDx()
        Self.scrollSelectionForm_ScrollSelectionFormTempHorizontalDx_t = scrollSelectionForm_l
        Return Self
    End Method
    

    Method getDx:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.scrollSelectionForm_ScrollSelectionFormTempHorizontalDx_t.getSelectedIndexForPointTempHorizontalDx(index, item, dx, dy)
    End Method
End Type

Type ScrollSelectionFormTempHorizontalDx_S
    Global jinst:ScrollSelectionFormTempHorizontalDx_S

    Function jc:ScrollSelectionFormTempHorizontalDx_S()
        If jinst = Null Then
            jinst = New ScrollSelectionFormTempHorizontalDx_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

