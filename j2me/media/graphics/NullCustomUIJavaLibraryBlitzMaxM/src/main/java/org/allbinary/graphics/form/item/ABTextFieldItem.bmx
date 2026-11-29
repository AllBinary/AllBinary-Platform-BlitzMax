' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses ABTextItem Font Canvas Visitor BasicColor StringUtil

Type ABTextFieldItem Extends ABTextItem
    Field font_ABTextFieldItem_t:Font
    

    Method jinit_ABTextFieldItem:ABTextFieldItem(canvas_l:Canvas, visitor_l:Visitor, label:String, value:String, maxSize:Int, layout:Int, altText:String, font_l:Font, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ABTextItem(label, layout, altText, backgroundBasicColor, foregroundBasicColor)
        Self.font_ABTextFieldItem_t = font_l
        Return Self
    End Method
    

    Method getLabel:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method setLabel(label:String)
    End Method
    

    Method getString:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method setString(string__l:String)
    End Method
    

    Method setFocus(state:Int)
    End Method
    

    Method getFontHeight:Int()
        Return Self.font_ABTextFieldItem_t.getHeight()
    End Method
    

    Method setBackgroundBasicColorP(basicColor_l:BasicColor)
    End Method
    

    Method setForegroundBasicColorP(basicColor_l:BasicColor)
    End Method
End Type

Type ABTextFieldItem_S
    Global jinst:ABTextFieldItem_S

    Function jc:ABTextFieldItem_S()
        If jinst = Null Then
            jinst = New ABTextFieldItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

