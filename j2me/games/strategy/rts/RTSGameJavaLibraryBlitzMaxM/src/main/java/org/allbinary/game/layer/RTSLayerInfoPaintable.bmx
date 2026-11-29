' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses InitUpdatePaintable NullInitUpdatePaintable Exception Graphics SelectionHudPaintable

Type RTSLayerInfoPaintable Extends InitUpdatePaintable
    Field initUpdatePaintable_RTSLayerInfoPaintable_t:InitUpdatePaintable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSLayerInfoPaintable()
        Self.initUpdatePaintable_RTSLayerInfoPaintable_t = NullInitUpdatePaintable_S.getInstance()
    End Method
    

    Method jinit_RTSLayerInfoPaintable:RTSLayerInfoPaintable()
        Self.jinit_InitUpdatePaintable()
        Self.jfields_RTSLayerInfoPaintable()
        Return Self
    End Method
    

    Method update()
        Self.initUpdatePaintable_RTSLayerInfoPaintable_t.update()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.initUpdatePaintable_RTSLayerInfoPaintable_t.paint(graphics_l)
    End Method
    

    Method updateRTSLayerInfoInit(hudPaintable:InitUpdatePaintable)
        Self.initUpdatePaintable_RTSLayerInfoPaintable_t = hudPaintable
    End Method
    

    Method updateRTSLayerInfoSelection(hudPaintable:SelectionHudPaintable)
        hudPaintable.updateSelectionInfo()
        Self.initUpdatePaintable_RTSLayerInfoPaintable_t = hudPaintable
    End Method
End Type

Type RTSLayerInfoPaintable_S
    Global jinst:RTSLayerInfoPaintable_S

    Function jc:RTSLayerInfoPaintable_S()
        If jinst = Null Then
            jinst = New RTSLayerInfoPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

