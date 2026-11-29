' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemIndexDx ScrollCurrentSelectionForm ABCustomItem Exception

Type TempHorizontalItemIndexDx Extends ItemIndexDx
    Field scrollCurrentSelectionForm_TempHorizontalItemIndexDx_t:ScrollCurrentSelectionForm
    

    Method jinit_TempHorizontalItemIndexDx:TempHorizontalItemIndexDx(scrollCurrentSelectionForm_l:ScrollCurrentSelectionForm)
        Self.jinit_ItemIndexDx()
        Self.scrollCurrentSelectionForm_TempHorizontalItemIndexDx_t = scrollCurrentSelectionForm_l
        Return Self
    End Method
    

    Method getDx:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.scrollCurrentSelectionForm_TempHorizontalItemIndexDx_t.getXTempHorizontalForm(index, item, dx, dy)
    End Method
End Type

Type TempHorizontalItemIndexDx_S
    Global jinst:TempHorizontalItemIndexDx_S

    Function jc:TempHorizontalItemIndexDx_S()
        If jinst = Null Then
            jinst = New TempHorizontalItemIndexDx_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

