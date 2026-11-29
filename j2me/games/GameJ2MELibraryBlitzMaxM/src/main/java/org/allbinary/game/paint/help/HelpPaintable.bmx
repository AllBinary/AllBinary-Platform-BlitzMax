' Generated Code Do Not Modify
' package org.allbinary.game.paint.help
' juses Paintable UpdateMyFontInterface DisplayInfoSingleton UpdateMyFontProcessor MyFontProcessor Anchor StringUtil BasicColor NullUtil Font Graphics

Type HelpPaintable Extends Paintable Implements UpdateMyFontInterface
    Field displayInfo:DisplayInfoSingleton
    Field updateMyFontProcessor:MyFontProcessor
    Field myFontProcessor_t:MyFontProcessor
    Field anchor:Int
    Field title:String
    Field inputInfo:String[]
    Field basicColor_t:BasicColor
    Field titleBeginWidth:Int
    Field beginWidthArray_HelpPaintable:Int[]
    Field charHeight_HelpPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HelpPaintable()
        Self.displayInfo = DisplayInfoSingleton_S.getInstance()
        Self.updateMyFontProcessor = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
        Self.anchor = Anchor_S.jc().TOP_LEFT
        Self.inputInfo = StringUtil_S.getInstance().getArrayInstance()
        Self.beginWidthArray_HelpPaintable = NullUtil_S.getInstance().NULL_INT_ARRAY
    End Method
    

    Method jinit_HelpPaintable:HelpPaintable(title:String, backgroundBasicColor:BasicColor, basicColor_l:BasicColor)
        Self.jinit_Paintable()
        Self.jfields_HelpPaintable()
        Self.title = title
        Self.basicColor_t = basicColor_l
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.titleBeginWidth = (font_l.stringWidth(Self.title) Sar 1)
        Self.charHeight_HelpPaintable = font_l.getHeight()
        Local size:Int = Self.inputInfo.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.beginWidthArray_HelpPaintable[index] = (font_l.stringWidth(Self.inputInfo[index]) Sar 1)
                index :+ 1
            Wend
        End If
        Self.myFontProcessor_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method setInputInfoP(inputInfo:String[])
        Self.inputInfo = inputInfo
        Self.beginWidthArray_HelpPaintable = New Int[Self.inputInfo.Length]
        Self.myFontProcessor_t = Self.updateMyFontProcessor
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_t.process(graphics_l)
        Local halfWidth:Int = Self.displayInfo.getLastHalfWidth()
        graphics_l.setColor(Self.basicColor_t.intValue())
        graphics_l.drawString(Self.title, halfWidth - Self.titleBeginWidth, Self.charHeight_HelpPaintable, Self.anchor)
        Local size:Int = Self.inputInfo.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            graphics_l.drawString(Self.inputInfo[index], halfWidth - Self.beginWidthArray_HelpPaintable[index], (index + 3) * Self.charHeight_HelpPaintable, Self.anchor)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type HelpPaintable_S
    Global jinst:HelpPaintable_S

    Function jc:HelpPaintable_S()
        If jinst = Null Then
            jinst = New HelpPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

