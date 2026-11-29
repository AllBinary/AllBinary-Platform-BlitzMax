' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses RTSLayerCompositePaintable StringUtil UpgradableRTSLayerHudPaintable StringMaker CommonSeps RTSLayer Graphics

Type UpgradableWideRTSLayerPaintable Extends RTSLayerCompositePaintable
    Field cost_UpgradableWideRTSLayerPaintable:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpgradableWideRTSLayerPaintable()
        Self.cost_UpgradableWideRTSLayerPaintable = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_UpgradableWideRTSLayerPaintable:UpgradableWideRTSLayerPaintable(upgradableRTSLayerHudPaintable_l:UpgradableRTSLayerHudPaintable)
        Self.jinit_RTSLayerCompositePaintable(upgradableRTSLayerHudPaintable_l)
        Self.jfields_UpgradableWideRTSLayerPaintable()
        Return Self
    End Method
    

    Method update(rtsLayer_l:RTSLayer)
        Super.update(rtsLayer_l)
        Self.setCost(New StringMaker.jinit_StringMaker().append(Self.getUpgradeCost()).append(CommonSeps_S.getInstance().SPACE).append(Self.getDownGradeCost()).toString())
    End Method
    

    Method paint(graphics_l:Graphics)
        graphics_l.drawString(Self.getCost(), Self.upgradableRTSLayerHudPaintable_t.textX, Self.upgradableRTSLayerHudPaintable_t.costY, 0)
    End Method
    

    Method setCost(cost:String)
        Self.cost_UpgradableWideRTSLayerPaintable = cost
    End Method
    

    Method getCost:String()
        Return Self.cost_UpgradableWideRTSLayerPaintable
    End Method
End Type

Type UpgradableWideRTSLayerPaintable_S
    Global jinst:UpgradableWideRTSLayerPaintable_S

    Function jc:UpgradableWideRTSLayerPaintable_S()
        If jinst = Null Then
            jinst = New UpgradableWideRTSLayerPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

