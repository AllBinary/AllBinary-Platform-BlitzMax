' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses StatePaintable Paintable NullPaintable Graphics

Type BasicGameDemoPaintable Extends StatePaintable
    Field mainDemoStatePaintable_BasicGameDemoPaintable:Paintable
    Field ownershipPaintable_BasicGameDemoPaintable:Paintable
    Field helpPaintableInterface_BasicGameDemoPaintable:Paintable
    Field currentStatePaintable_BasicGameDemoPaintable:Paintable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGameDemoPaintable()
        Self.currentStatePaintable_BasicGameDemoPaintable = NullPaintable_S.getInstance()
    End Method
    

    Method jinit_BasicGameDemoPaintable:BasicGameDemoPaintable(mainDemoStatePaintable:Paintable, ownershipPaintable:Paintable, helpPaintableInterface:Paintable)
        Self.jinit_StatePaintable()
        Self.jfields_BasicGameDemoPaintable()
        Self.mainDemoStatePaintable_BasicGameDemoPaintable = mainDemoStatePaintable
        Self.setCurrentStatePaintable(NullPaintable_S.getInstance())
        Self.ownershipPaintable_BasicGameDemoPaintable = ownershipPaintable
        Self.helpPaintableInterface_BasicGameDemoPaintable = helpPaintableInterface
        Return Self
    End Method
    

    Method setState(state:Int)
        If state = 0 Then
            Self.setCurrentStatePaintable(Self.getMainDemoStatePaintable())
        ElseIf state = 1 Then
            Self.setCurrentStatePaintable(Self.helpPaintableInterface_BasicGameDemoPaintable)
        Else
            Self.setCurrentStatePaintable(Self.ownershipPaintable_BasicGameDemoPaintable)
        End If
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.getCurrentStatePaintable().paint(graphics_l)
    End Method
    

    Method getHelpPaintableInterface:Paintable()
        Return Self.helpPaintableInterface_BasicGameDemoPaintable
    End Method
    

    Method setCurrentStatePaintable(currentStatePaintable:Paintable)
        Self.currentStatePaintable_BasicGameDemoPaintable = currentStatePaintable
    End Method
    

    Method getCurrentStatePaintable:Paintable()
        Return Self.currentStatePaintable_BasicGameDemoPaintable
    End Method
    

    Method getMainDemoStatePaintable:Paintable()
        Return Self.mainDemoStatePaintable_BasicGameDemoPaintable
    End Method
End Type

Type BasicGameDemoPaintable_S
    Global jinst:BasicGameDemoPaintable_S

    Function jc:BasicGameDemoPaintable_S()
        If jinst = Null Then
            jinst = New BasicGameDemoPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

