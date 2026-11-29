' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexDx ScrollCurrentSelectionForm ABCustomItem Exception

Type HorizontalItemIndexDx Extends ItemIndexDx
    Field scrollCurrentSelectionForm_HorizontalItemIndexDx_t:ScrollCurrentSelectionForm
    

    Method jinit_HorizontalItemIndexDx:HorizontalItemIndexDx(scrollCurrentSelectionForm_l:ScrollCurrentSelectionForm)
        Self.jinit_ItemIndexDx()
        Self.scrollCurrentSelectionForm_HorizontalItemIndexDx_t = scrollCurrentSelectionForm_l
        Return Self
    End Method
    

    Method getDx:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.scrollCurrentSelectionForm_HorizontalItemIndexDx_t.getXHorizontalForm(index, item, dx, dy)
    End Method
End Type

Type HorizontalItemIndexDx_S
    Global jinst:HorizontalItemIndexDx_S

    Function jc:HorizontalItemIndexDx_S()
        If jinst = Null Then
            jinst = New HorizontalItemIndexDx_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

