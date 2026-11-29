' Generated Code Do Not Modify
' package org.allbinary.graphics.draw
' juses UpdateMyFontInterface UpdateMyFontProcessor MyFontProcessor CharArrayFactory Graphics

Type KeyValueDrawCharArray Extends JObject Implements UpdateMyFontInterface
    Field myFontProcessor_KeyValueDrawCharArray_t:MyFontProcessor
    Field LABEL_KeyValueDrawCharArray:String
    Field labelX_KeyValueDrawCharArray:Int
    Field valueX_KeyValueDrawCharArray:Int
    Field value_KeyValueDrawCharArray:Int[]
    Field len__KeyValueDrawCharArray:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeyValueDrawCharArray()
        Self.myFontProcessor_KeyValueDrawCharArray_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.value_KeyValueDrawCharArray = CharArrayFactory_S.getInstance().getZeroCharArray()
    End Method
    

    Method jinit_KeyValueDrawCharArray:KeyValueDrawCharArray(label:String, x:Int)
        Self.jfields_KeyValueDrawCharArray()
        Self.LABEL_KeyValueDrawCharArray = label
        Self.labelX_KeyValueDrawCharArray = x
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local labelWidth:Int = graphics_l.getFont().stringWidth(Self.LABEL_KeyValueDrawCharArray) - (Self.LABEL_KeyValueDrawCharArray).Length
        Self.valueX_KeyValueDrawCharArray = labelWidth + Self.labelX_KeyValueDrawCharArray
        Self.myFontProcessor_KeyValueDrawCharArray_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method paint(graphics_l:Graphics, y:Int)
        Self.myFontProcessor_KeyValueDrawCharArray_t.process(graphics_l)
        graphics_l.drawString(Self.LABEL_KeyValueDrawCharArray, Self.labelX_KeyValueDrawCharArray, y, 0)
        graphics_l.drawChars(Self.value_KeyValueDrawCharArray, 0, Self.len__KeyValueDrawCharArray, Self.valueX_KeyValueDrawCharArray, y, 0)
    End Method
    

    Method update(value:Int[], len_:Int)
        Self.value_KeyValueDrawCharArray = value
        Self.len__KeyValueDrawCharArray = len_
    End Method
End Type

Type KeyValueDrawCharArray_S
    Global jinst:KeyValueDrawCharArray_S

    Function jc:KeyValueDrawCharArray_S()
        If jinst = Null Then
            jinst = New KeyValueDrawCharArray_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

