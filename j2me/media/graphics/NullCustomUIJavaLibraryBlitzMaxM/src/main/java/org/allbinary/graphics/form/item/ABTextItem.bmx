' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses CustomCustomItem ABCustomItemInterface BasicColor Graphics ABStringComponent

Type ABTextItem Extends CustomCustomItem Implements ABCustomItemInterface
    

    Method jinit_ABTextItem:ABTextItem(label:String, layout:Int, altText:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_CustomCustomItem(label, backgroundBasicColor, foregroundBasicColor)
        Return Self
    End Method
    

    Method keyPressed(keyCode:Int)
    End Method
    

    Method paintUnselected(graphics_l:Graphics, x:Int, y:Int)
    End Method
    

    Method getLabelStringComponent:ABStringComponent()
        Return ABStringComponent_S.jc().NULL_STRING_COMPONENT
    End Method
    

    Method getMinimumWidth:Int()
        Return Super.getMinimumWidth()
    End Method
    

    Method getMinimumHeight:Int()
        Return Super.getMinimumHeight()
    End Method
    

    Method getLabel:String()
        Return Super.getLabel()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x, y)
    End Method
End Type

Type ABTextItem_S
    Global jinst:ABTextItem_S

    Function jc:ABTextItem_S()
        If jinst = Null Then
            jinst = New ABTextItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

