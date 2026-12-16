' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.health
' juses BasicHud PaintableInterface HealthListenerInterface Animation Health GameTickTimeDelayHelperFactory GameTickTimeDelayHelper BasicColorFactory Exception NoTimeDelayHelper TimeDelayHelper Graphics

Type HealthHudWidget Extends BasicHud Implements PaintableInterface, HealthListenerInterface
    Field healthScale_HealthHudWidget:Int
    Field animationInterface:Animation
    Field healthInterface:Health
    Field max:Int
    Field xArray_HealthHudWidget:Int[]
    Field gameTickTimeDelayHelper_HealthHudWidget_t:GameTickTimeDelayHelper
    Field timeDelayHelper_HealthHudWidget_t:TimeDelayHelper
    Field slowBeatTimeDelayHelper_HealthHudWidget:TimeDelayHelper
    Field mediumBeatTimeDelayHelper_HealthHudWidget:TimeDelayHelper
    Field fastBeatTimeDelayHelper_HealthHudWidget:TimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HealthHudWidget()
        Self.gameTickTimeDelayHelper_HealthHudWidget_t = GameTickTimeDelayHelperFactory_S.getInstance()
        Self.timeDelayHelper_HealthHudWidget_t = NoTimeDelayHelper_S.jc().SINGLETON
        Self.slowBeatTimeDelayHelper_HealthHudWidget = New TimeDelayHelper.jinit_TimeDelayHelper(1280)
        Self.mediumBeatTimeDelayHelper_HealthHudWidget = New TimeDelayHelper.jinit_TimeDelayHelper(640)
        Self.fastBeatTimeDelayHelper_HealthHudWidget = New TimeDelayHelper.jinit_TimeDelayHelper(320)
    End Method
    

    Method jinit_HealthHudWidget:HealthHudWidget(animationInterface:Animation, healthInterface:Health, location:Int, direction:Int)
        Self.jinit_BasicHud(location, direction, 2, BasicColorFactory_S.getInstance().WHITE)
        Self.jfields_HealthHudWidget()
        Self.animationInterface = animationInterface
        Self.healthInterface = healthInterface
        Self.healthInterface.addListener(Self)
        Self.healthScale_HealthHudWidget = (Self.healthInterface.getMaxHealth() / 6) + 1
        Self.onHealthChange()
        Self.updateMaxWidth = healthInterface.getMaxHealth() * 16
        Self.updateMaxHeight = 16
        Self.xArray_HealthHudWidget = New Int[30]
        Self.update()
        Return Self
    End Method
    

    Method update()
        If Self.xArray_HealthHudWidget <> Null Then
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < Self.xArray_HealthHudWidget.Length
                Self.xArray_HealthHudWidget[index] = Self.getX() + (index * 16)
                    index :+ 1
                Wend
            End If
        End If
    End Method
    

    Method setX(x:Int)
        Super.setX(x)
        Self.update()
    End Method
    

    Method onHealthChange()
        Self.max = (Self.healthInterface.getHealth() / JR.nzI(Self.healthScale_HealthHudWidget))
        Self.timeDelayHelper_HealthHudWidget_t = NoTimeDelayHelper_S.jc().SINGLETON
        If (Self.max <= 1) And Self.healthInterface.isAlive() Then
            Self.max = 1
            If (Self.healthScale_HealthHudWidget - Self.healthInterface.getHealth()) > ((Self.healthScale_HealthHudWidget * 2) / 3) Then
                Self.timeDelayHelper_HealthHudWidget_t = Self.slowBeatTimeDelayHelper_HealthHudWidget
            ElseIf (Self.healthScale_HealthHudWidget - Self.healthInterface.getHealth()) > (Self.healthScale_HealthHudWidget / 3) Then
                Self.timeDelayHelper_HealthHudWidget_t = Self.mediumBeatTimeDelayHelper_HealthHudWidget
            Else
                Self.timeDelayHelper_HealthHudWidget_t = Self.fastBeatTimeDelayHelper_HealthHudWidget
            End If
        End If
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_t.process(graphics_l)
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < Self.max
            If Self.timeDelayHelper_HealthHudWidget_t.isTime(Self.gameTickTimeDelayHelper_HealthHudWidget_t.startTime) Then
                Self.animationInterface.paintXY(graphics_l, Self.xArray_HealthHudWidget[index], Self.getY())
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
End Type

Type HealthHudWidget_S
    Global jinst:HealthHudWidget_S

    Function jc:HealthHudWidget_S()
        If jinst = Null Then
            jinst = New HealthHudWidget_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

