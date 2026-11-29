' Generated Code Do Not Modify
' package org.allbinary.graphics.draw
' juses UpdateMyFontInterface DrawStringUtil UpdateMyFontProcessor MyFontProcessor Font Graphics

Type CanvasDrawLineString Extends JObject Implements UpdateMyFontInterface
    Field drawStringUtil_CanvasDrawLineString_t:DrawStringUtil
    Field myFontProcessor_CanvasDrawLineString_t:MyFontProcessor
    Field x_CanvasDrawLineString:Int
    Field y_CanvasDrawLineString:Int
    Field fontHeight_CanvasDrawLineString:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CanvasDrawLineString()
        Self.drawStringUtil_CanvasDrawLineString_t = DrawStringUtil_S.getInstance()
        Self.myFontProcessor_CanvasDrawLineString_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.fontHeight_CanvasDrawLineString = 0
    End Method
    

    Method jinit_CanvasDrawLineString:CanvasDrawLineString(x:Int, y:Int)
        Self.jfields_CanvasDrawLineString()
        Self.x_CanvasDrawLineString = x
        Self.y_CanvasDrawLineString = y
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.fontHeight_CanvasDrawLineString = font_l.getHeight()
        Self.myFontProcessor_CanvasDrawLineString_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method paint(graphics_l:Graphics, string__l:String, line:Int)
        Self.myFontProcessor_CanvasDrawLineString_t.process(graphics_l)
        Self.drawStringUtil_CanvasDrawLineString_t.drawCenterString(graphics_l, string__l, 0, (string__l).Length, Self.x_CanvasDrawLineString, Self.y_CanvasDrawLineString + (line * Self.fontHeight_CanvasDrawLineString))
    End Method
End Type

Type CanvasDrawLineString_S
    Global jinst:CanvasDrawLineString_S
    Field NULL_CANVAS_DRAW_LINE_STRING:CanvasDrawLineString

    Function jc:CanvasDrawLineString_S()
        If jinst = Null Then
            jinst = New CanvasDrawLineString_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_CANVAS_DRAW_LINE_STRING = New CanvasDrawLineString.jinit_CanvasDrawLineString(0, 0)
    End Method
End Type

