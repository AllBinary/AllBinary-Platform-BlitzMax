' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses ScrollCurrentSelectionForm ABCustomItem ItemPaintableFactory BasicColor Exception FormTypeFactory Rectangle

Type PreGameScrollSelectionForm Extends ScrollCurrentSelectionForm
    

    Method jinit_PreGameScrollSelectionForm:PreGameScrollSelectionForm(title:String, items:ABCustomItem[], formPaintableFactory:ItemPaintableFactory, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ScrollCurrentSelectionForm(title, items, formPaintableFactory, 0, 3, False, backgroundBasicColor, foregroundBasicColor)
        Return Self
    End Method
    

    Method init_a1(rectangle_l:Rectangle)
        Super.init(rectangle_l, FormTypeFactory_S.getInstance().TEMP_HORIZONTAL_FORM)
    End Method
End Type

Type PreGameScrollSelectionForm_S
    Global jinst:PreGameScrollSelectionForm_S

    Function jc:PreGameScrollSelectionForm_S()
        If jinst = Null Then
            jinst = New PreGameScrollSelectionForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

