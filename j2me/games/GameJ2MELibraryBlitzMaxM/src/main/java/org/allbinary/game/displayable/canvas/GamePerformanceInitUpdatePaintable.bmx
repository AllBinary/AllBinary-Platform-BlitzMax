' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses InitUpdatePaintable UpdateMyFontInterface DisplayInfoSingleton UpdateMyFontProcessor MyFontProcessor Font Graphics GameStatisticsFactory BasicColorFactory

Type GamePerformanceInitUpdatePaintable Extends InitUpdatePaintable Implements UpdateMyFontInterface
    Field halfHeight_GamePerformanceInitUpdatePaintable:Int
    Field yArray_GamePerformanceInitUpdatePaintable:Int[]
    Field myFontProcessor_GamePerformanceInitUpdatePaintable_t:MyFontProcessor
    Field baseRefreshHelperCharArray_GamePerformanceInitUpdatePaintable:Int[][]
    Field defaultStringWidth_GamePerformanceInitUpdatePaintable:Int
    Field RED_GamePerformanceInitUpdatePaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GamePerformanceInitUpdatePaintable()
        Self.halfHeight_GamePerformanceInitUpdatePaintable = DisplayInfoSingleton_S.getInstance().getLastHalfHeight()
        Self.yArray_GamePerformanceInitUpdatePaintable = [Int(Self.halfHeight_GamePerformanceInitUpdatePaintable + 30), Int(Self.halfHeight_GamePerformanceInitUpdatePaintable + 30), Int((Self.halfHeight_GamePerformanceInitUpdatePaintable + 30) + 15), Int((Self.halfHeight_GamePerformanceInitUpdatePaintable + 30) + 15), Int((Self.halfHeight_GamePerformanceInitUpdatePaintable + 30) + 30), Int((Self.halfHeight_GamePerformanceInitUpdatePaintable + 30) + 30), Int((Self.halfHeight_GamePerformanceInitUpdatePaintable + 30) + 45), Int((Self.halfHeight_GamePerformanceInitUpdatePaintable + 30) + 45)]
        Self.myFontProcessor_GamePerformanceInitUpdatePaintable_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.baseRefreshHelperCharArray_GamePerformanceInitUpdatePaintable = JR.jnewArray2_Int(0, 0)
        Self.RED_GamePerformanceInitUpdatePaintable = BasicColorFactory_S.getInstance().RED.intValue()
    End Method

    Method jinit_GamePerformanceInitUpdatePaintable:GamePerformanceInitUpdatePaintable()
        Self.jinit_InitUpdatePaintable()
        Self.jfields_GamePerformanceInitUpdatePaintable()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.defaultStringWidth_GamePerformanceInitUpdatePaintable = MyFontProcessor_S.defaultStringWidth(font_l, 2)
        Self.myFontProcessor_GamePerformanceInitUpdatePaintable_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method init()
    End Method
    

    Method update()
        Self.baseRefreshHelperCharArray_GamePerformanceInitUpdatePaintable = GameStatisticsFactory_S.getInstance().to2DCharArray()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_GamePerformanceInitUpdatePaintable_t.process(graphics_l)
        graphics_l.setColor(Self.RED_GamePerformanceInitUpdatePaintable)
        Local charArray:Int[]
        Local charArray2:Int[]
        Local size2:Int = 0
        Local size3:Int = 0
        Local size:Int = Self.baseRefreshHelperCharArray_GamePerformanceInitUpdatePaintable.Length - 2
        If 1 Then
            Local index:Int = size
            #jl1
            While index >= 0
            charArray = Self.baseRefreshHelperCharArray_GamePerformanceInitUpdatePaintable[index]
            charArray2 = Self.baseRefreshHelperCharArray_GamePerformanceInitUpdatePaintable[index + 1]
            size2 = charArray.Length
            size3 = charArray2.Length
            graphics_l.drawChars(charArray, 0, size2, 0, Self.yArray_GamePerformanceInitUpdatePaintable[index], 0)
            graphics_l.drawChars(charArray2, 0, size3, size2 * Self.defaultStringWidth_GamePerformanceInitUpdatePaintable, Self.yArray_GamePerformanceInitUpdatePaintable[index + 1], 0)
                index :- 2
            Wend
        End If
    End Method
End Type

Type GamePerformanceInitUpdatePaintable_S
    Global jinst:GamePerformanceInitUpdatePaintable_S

    Function jc:GamePerformanceInitUpdatePaintable_S()
        If jinst = Null Then
            jinst = New GamePerformanceInitUpdatePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

