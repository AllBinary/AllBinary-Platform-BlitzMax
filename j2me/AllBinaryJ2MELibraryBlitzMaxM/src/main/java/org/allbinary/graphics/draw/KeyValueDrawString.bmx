' Generated Code Do Not Modify
' package org.allbinary.graphics.draw
' juses UpdateMyFontInterface UpdateMyFontProcessor MyFontProcessor StringUtil Graphics

Type KeyValueDrawString Extends JObject Implements UpdateMyFontInterface
    Field myFontProcessor_KeyValueDrawString_t:MyFontProcessor
    Field LABEL_KeyValueDrawString:String
    Field labelX_KeyValueDrawString:Int
    Field valueX_KeyValueDrawString:Int
    Field value_KeyValueDrawString:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeyValueDrawString()
        Self.myFontProcessor_KeyValueDrawString_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.value_KeyValueDrawString = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_KeyValueDrawString:KeyValueDrawString(label:String, x:Int)
        Self.jfields_KeyValueDrawString()
        Self.LABEL_KeyValueDrawString = label
        Self.labelX_KeyValueDrawString = x
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local labelWidth:Int = graphics_l.getFont().stringWidth(Self.LABEL_KeyValueDrawString) - (Self.LABEL_KeyValueDrawString).Length
        Self.valueX_KeyValueDrawString = labelWidth + Self.labelX_KeyValueDrawString
        Self.myFontProcessor_KeyValueDrawString_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method paint(graphics_l:Graphics, y:Int)
        Self.myFontProcessor_KeyValueDrawString_t.process(graphics_l)
        graphics_l.drawString(Self.LABEL_KeyValueDrawString, Self.labelX_KeyValueDrawString, y, 0)
        graphics_l.drawString(Self.value_KeyValueDrawString, Self.valueX_KeyValueDrawString, y, 0)
    End Method
    

    Method update(value:String)
        Self.value_KeyValueDrawString = value
    End Method
End Type

Type KeyValueDrawString_S
    Global jinst:KeyValueDrawString_S

    Function jc:KeyValueDrawString_S()
        If jinst = Null Then
            jinst = New KeyValueDrawString_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

