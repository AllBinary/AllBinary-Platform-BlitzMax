' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.level
' juses BasicHud PaintableInterface Exception NullUtil PrimitiveLongUtil BasicColorFactory Font Graphics

Type LevelHudWidget Extends BasicHud Implements PaintableInterface
    Field level_LevelHudWidget:Int
    Field maxlevel_LevelHudWidget:Int
    Field levelString_LevelHudWidget:Int[]
    Field levelNumberCharArray_LevelHudWidget:Int[]
    Field levelNumberTotalDigits_LevelHudWidget:Int
    Field offset_LevelHudWidget:Int
    Field primitiveLongUtil_LevelHudWidget_t:PrimitiveLongUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LevelHudWidget()
        Self.levelNumberCharArray_LevelHudWidget = NullUtil_S.getInstance().NULL_CHAR_ARRAY
    End Method
    

    Method jinit_LevelHudWidget:LevelHudWidget(maxlevel:Int, location:Int, direction:Int)
        Self.jinit_BasicHud(location, direction, 2, BasicColorFactory_S.getInstance().GREY)
        Self.jfields_LevelHudWidget()
        Self.primitiveLongUtil_LevelHudWidget_t = PrimitiveLongUtil_S.createPowerOfTen(1000)
        Local LEVEL_l:String = "Lv "
        Self.levelString_LevelHudWidget = JR.string_toCharArray(LEVEL_l)
        Self.maxlevel_LevelHudWidget = maxlevel
        Self.level_LevelHudWidget = maxlevel
        Self.update()
        Self.updateMaxHeight = 14
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.updateMaxWidth = font_l.getSize() * 4
        Self.offset_LevelHudWidget = font_l.charsWidth(Self.levelString_LevelHudWidget, 0, Self.levelString_LevelHudWidget.Length) + font_l.getSize()
        Super.updateMeasurement(graphics_l)
    End Method
    

    Method update()
        Self.levelNumberCharArray_LevelHudWidget = Self.primitiveLongUtil_LevelHudWidget_t.getCharArray(Self.level_LevelHudWidget)
        Self.levelNumberTotalDigits_LevelHudWidget = Self.primitiveLongUtil_LevelHudWidget_t.getCurrentTotalDigits()
    End Method
    

    Method setLevel(level_l:Int)
        Self.level_LevelHudWidget = level_l
        Self.update()
    End Method
    

    Method nextLevel()
        Self.level_LevelHudWidget :+ 1
        Self.update()
    End Method
    

    Method previousLevel()
        Self.level_LevelHudWidget :- 1
        If Self.level_LevelHudWidget < 0 Then
            Self.level_LevelHudWidget = 0
        End If
        Self.update()
    End Method
    

    Method isComplete:Int()
        If Self.level_LevelHudWidget <= Self.maxlevel_LevelHudWidget Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paintDX(graphics_l, Self.levelString_LevelHudWidget, 0, Self.levelString_LevelHudWidget.Length, Self.levelNumberCharArray_LevelHudWidget, 0, Self.levelNumberTotalDigits_LevelHudWidget, Self.offset_LevelHudWidget)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
End Type

Type LevelHudWidget_S
    Global jinst:LevelHudWidget_S

    Function jc:LevelHudWidget_S()
        If jinst = Null Then
            jinst = New LevelHudWidget_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createHud:LevelHudWidget(maxlevel:Int, location:Int, direction:Int)
        Return New LevelHudWidget.jinit_LevelHudWidget(maxlevel, location, direction)
    End Function
End Type

