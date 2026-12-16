' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses Paintable UpdateMyFontInterface DisplayInfoSingleton CanvasStrings UpdateMyFontProcessor MyFontProcessor Anchor Font Graphics

Type AboutPaintable Extends Paintable Implements UpdateMyFontInterface
    Field displayInfoSingleton_AboutPaintable_t:DisplayInfoSingleton
    Field ABOUT_AboutPaintable:String
    Field info_AboutPaintable:String[]
    Field developers_AboutPaintable:String[]
    Field paintableArray_AboutPaintable:Paintable[]
    Field myFontProcessor_AboutPaintable_t:MyFontProcessor
    Field charHeight_AboutPaintable:Int
    Field aboutBeginWidth_AboutPaintable:Int
    Field infoBeginWidth_AboutPaintable:Int[]
    Field developersBeginWidth_AboutPaintable:Int[]
    Field anchor_AboutPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AboutPaintable()
        Self.displayInfoSingleton_AboutPaintable_t = DisplayInfoSingleton_S.getInstance()
        Self.ABOUT_AboutPaintable = CanvasStrings_S.getInstance().ABOUT
        Self.paintableArray_AboutPaintable = [Paintable(Self)]
        Self.myFontProcessor_AboutPaintable_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.anchor_AboutPaintable = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_AboutPaintable:AboutPaintable(info:String[], developers:String[])
        Self.jinit_Paintable()
        Self.jfields_AboutPaintable()
        Self.info_AboutPaintable = info
        Self.infoBeginWidth_AboutPaintable = New Int[Self.info_AboutPaintable.Length]
        Self.developers_AboutPaintable = developers
        Self.developersBeginWidth_AboutPaintable = New Int[Self.developers_AboutPaintable.Length]
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.charHeight_AboutPaintable = font_l.getHeight()
        Self.aboutBeginWidth_AboutPaintable = (font_l.stringWidth(Self.ABOUT_AboutPaintable) Sar 1)
        Local infoSize:Int = Self.info_AboutPaintable.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < infoSize
            Self.infoBeginWidth_AboutPaintable[index] = (font_l.stringWidth(Self.info_AboutPaintable[index]) Sar 1)
                index :+ 1
            Wend
        End If
        Local size:Int = Self.developers_AboutPaintable.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Self.developersBeginWidth_AboutPaintable[index] = (font_l.stringWidth(Self.developers_AboutPaintable[index]) Sar 1)
                index :+ 1
            Wend
        End If
        Self.myFontProcessor_AboutPaintable_t = MyFontProcessor(MyFontProcessor_S.getInstance())
    End Method
    

    Method getPaintableArrayInstance:Paintable[]()
        Return Self.paintableArray_AboutPaintable
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_AboutPaintable_t.process(graphics_l)
        Local halfWidth:Int = Self.displayInfoSingleton_AboutPaintable_t.getLastHalfWidth()
        graphics_l.drawString(Self.ABOUT_AboutPaintable, halfWidth - Self.aboutBeginWidth_AboutPaintable, 2 * Self.charHeight_AboutPaintable, Self.anchor_AboutPaintable)
        Local infoSize:Int = Self.info_AboutPaintable.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < infoSize
            graphics_l.drawString(Self.info_AboutPaintable[index], halfWidth - Self.infoBeginWidth_AboutPaintable[index], (4 + index) * Self.charHeight_AboutPaintable, Self.anchor_AboutPaintable)
                index :+ 1
            Wend
        End If
        Local size:Int = Self.developers_AboutPaintable.Length
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            graphics_l.drawString(Self.developers_AboutPaintable[index], halfWidth - Self.developersBeginWidth_AboutPaintable[index], ((5 + infoSize) + index) * Self.charHeight_AboutPaintable, Self.anchor_AboutPaintable)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type AboutPaintable_S
    Global jinst:AboutPaintable_S

    Function jc:AboutPaintable_S()
        If jinst = Null Then
            jinst = New AboutPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:AboutPaintable(info:String[], developers:String[])
        Return New AboutPaintable.jinit_AboutPaintable(info, developers)
    End Function
End Type

