' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexDx ScrollCurrentSelectionForm ABCustomItem Exception

Type VerticalItemIndexDx Extends ItemIndexDx
    Field scrollCurrentSelectionForm_VerticalItemIndexDx_t:ScrollCurrentSelectionForm
    

    Method jinit_VerticalItemIndexDx:VerticalItemIndexDx(scrollCurrentSelectionForm_l:ScrollCurrentSelectionForm)
        Self.jinit_ItemIndexDx()
        Self.scrollCurrentSelectionForm_VerticalItemIndexDx_t = scrollCurrentSelectionForm_l
        Return Self
    End Method
    

    Method getDx:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.scrollCurrentSelectionForm_VerticalItemIndexDx_t.getXVerticalForm(index, item, dx, dy)
    End Method
End Type

Type VerticalItemIndexDx_S
    Global jinst:VerticalItemIndexDx_S

    Function jc:VerticalItemIndexDx_S()
        If jinst = Null Then
            jinst = New VerticalItemIndexDx_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

