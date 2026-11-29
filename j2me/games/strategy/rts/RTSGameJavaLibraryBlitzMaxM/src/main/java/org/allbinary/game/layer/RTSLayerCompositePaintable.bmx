' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses Paintable StringUtil UpgradableRTSLayerHudPaintable StringMaker RTSLayer Graphics

Type RTSLayerCompositePaintable Extends Paintable
    Field upgradeCost_RTSLayerCompositePaintable:String
    Field downGradeCost_RTSLayerCompositePaintable:String
    Field UPGRADE_RTSLayerCompositePaintable:String
    Field DOWNGRADE_RTSLayerCompositePaintable:String
    Field upgradableRTSLayerHudPaintable_t:UpgradableRTSLayerHudPaintable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSLayerCompositePaintable()
        Self.upgradeCost_RTSLayerCompositePaintable = StringUtil_S.getInstance().EMPTY_STRING
        Self.downGradeCost_RTSLayerCompositePaintable = StringUtil_S.getInstance().EMPTY_STRING
        Self.UPGRADE_RTSLayerCompositePaintable = "Up: $"
        Self.DOWNGRADE_RTSLayerCompositePaintable = "Down: $-"
    End Method
    

    Method jinit_RTSLayerCompositePaintable:RTSLayerCompositePaintable(upgradableRTSLayerHudPaintable_l:UpgradableRTSLayerHudPaintable)
        Self.jinit_Paintable()
        Self.jfields_RTSLayerCompositePaintable()
        Self.upgradableRTSLayerHudPaintable_t = upgradableRTSLayerHudPaintable_l
        Return Self
    End Method
    

    Method update(rtsLayer_l:RTSLayer)
        If rtsLayer_l.isUpgradeable() Then
            Self.setUpgradeCost(New StringMaker.jinit_StringMaker().append(Self.UPGRADE_RTSLayerCompositePaintable).appendint(Int(rtsLayer_l.getUpgradeCost())).toString())
        Else
            Self.setUpgradeCost(StringUtil_S.getInstance().EMPTY_STRING)
        End If
        If rtsLayer_l.isDowngradeable() Then
            Self.setDownGradeCost(New StringMaker.jinit_StringMaker().append(Self.DOWNGRADE_RTSLayerCompositePaintable).appendint(rtsLayer_l.getDowngradeCost()).toString())
        Else
            Self.setDownGradeCost(StringUtil_S.getInstance().EMPTY_STRING)
        End If
    End Method
    

    Method paint(graphics_l:Graphics)
        graphics_l.drawString(Self.getDownGradeCost(), Self.upgradableRTSLayerHudPaintable_t.textX, Self.upgradableRTSLayerHudPaintable_t.costY1, 0)
        graphics_l.drawString(Self.getUpgradeCost(), Self.upgradableRTSLayerHudPaintable_t.textX, Self.upgradableRTSLayerHudPaintable_t.costY, 0)
    End Method
    

    Method setUpgradeCost(upgradeCost:String)
        Self.upgradeCost_RTSLayerCompositePaintable = upgradeCost
    End Method
    

    Method getUpgradeCost:String()
        Return Self.upgradeCost_RTSLayerCompositePaintable
    End Method
    

    Method setDownGradeCost(downGradeCost:String)
        Self.downGradeCost_RTSLayerCompositePaintable = downGradeCost
    End Method
    

    Method getDownGradeCost:String()
        Return Self.downGradeCost_RTSLayerCompositePaintable
    End Method
End Type

Type RTSLayerCompositePaintable_S
    Global jinst:RTSLayerCompositePaintable_S

    Function jc:RTSLayerCompositePaintable_S()
        If jinst = Null Then
            jinst = New RTSLayerCompositePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

