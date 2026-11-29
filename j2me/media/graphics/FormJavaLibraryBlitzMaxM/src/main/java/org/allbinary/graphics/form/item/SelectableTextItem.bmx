' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses ABTextItem BasicColor ABStringComponent Graphics

Type SelectableTextItem Extends ABTextItem
    

    Method jinit_SelectableTextItem:SelectableTextItem(label:String, layout:Int, altText:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ABTextItem(label, layout, altText, backgroundBasicColor, foregroundBasicColor)
        Return Self
    End Method
    

    Method isFocusable:Int()
        Return True
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.myFontProcessor_t.process(graphics_l)
        Local stringComponent:ABStringComponent = Self.getLabelStringComponent()
        If stringComponent <> Null Then
            graphics_l.setColor(stringComponent.getForegroundBasicColor().intValue())
        End If
        graphics_l.drawString(Self.getLabel(), x + 2, y, 0)
    End Method
End Type

Type SelectableTextItem_S
    Global jinst:SelectableTextItem_S

    Function jc:SelectableTextItem_S()
        If jinst = Null Then
            jinst = New SelectableTextItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

