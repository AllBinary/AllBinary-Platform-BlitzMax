' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.life
' juses BasicHud PaintableInterface Life Animation BasicColorFactory Exception Graphics DisplayChangeEvent

Type LivesHudWidget Extends BasicHud Implements PaintableInterface
    Field lifeInterface_LivesHudWidget:Life
    Field xArray_LivesHudWidget:Int[]
    Field animationInterface_LivesHudWidget:Animation
    

    Method jinit_LivesHudWidget:LivesHudWidget(animationInterface:Animation, lifeInterface:Life, location:Int, direction:Int)
        Self.jinit_BasicHud(location, direction, 2, BasicColorFactory_S.getInstance().WHITE)
        Self.lifeInterface_LivesHudWidget = lifeInterface
        Local size:Int = Self.getLifeInterface().getMaxlives()
        Self.xArray_LivesHudWidget = New Int[size]
        Self.animationInterface_LivesHudWidget = animationInterface
        Self.updateMaxWidth = Self.lifeInterface_LivesHudWidget.getMaxlives() * 16
        Self.updateMaxHeight = 16
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Super.updateMeasurement(graphics_l)
        Local maxLives:Int = Self.getLifeInterface().getMaxlives()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < maxLives
            Self.xArray_LivesHudWidget[index] = Self.getX() + (index * 16)
                index :+ 1
            Wend
        End If
    End Method
    

    Method onDisplayChangeEvent(displayChangeEvent_l:DisplayChangeEvent)
        Super.onDisplayChangeEvent(displayChangeEvent_l)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
    End Method
    

    Method setX(x:Int)
        Super.setX(x)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_t.process(graphics_l)
        If 1 Then
            Local index:Int = Self.getLifeInterface().get()
            #jl2
            While JR.preAddI(index, -1) >= 0
            Self.animationInterface_LivesHudWidget.paintXY(graphics_l, Self.xArray_LivesHudWidget[index], Self.getY())
            Wend
        End If
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
    

    Method getLifeInterface:Life()
        Return Self.lifeInterface_LivesHudWidget
    End Method
End Type

Type LivesHudWidget_S
    Global jinst:LivesHudWidget_S

    Function jc:LivesHudWidget_S()
        If jinst = Null Then
            jinst = New LivesHudWidget_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

