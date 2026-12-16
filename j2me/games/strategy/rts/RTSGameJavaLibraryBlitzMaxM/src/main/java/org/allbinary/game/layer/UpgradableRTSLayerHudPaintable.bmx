' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses SelectionHudPaintable CollidableDestroyableDamageableLayer RTSLayerCompositePaintable Font MyFontProcessor Graphics CommonButtons DisplayInfoSingleton UpgradableWideRTSLayerPaintable RTSLayer CharArrayFactory

Type UpgradableRTSLayerHudPaintable Extends SelectionHudPaintable
    Field PERCENT_UpgradableRTSLayerHudPaintable:String
    Field rtsLayer_UpgradableRTSLayerHudPaintable:CollidableDestroyableDamageableLayer
    Field costY:Int
    Field costY1:Int
    Field percentCompleteX2_UpgradableRTSLayerHudPaintable:Int
    Field rtsLayerCompositePaintableLateInit_UpgradableRTSLayerHudPaintable:RTSLayerCompositePaintable
    Field charHeight_UpgradableRTSLayerHudPaintable:Int
    Field charWidth_UpgradableRTSLayerHudPaintable:Int
    Field percentComplete_UpgradableRTSLayerHudPaintable:Int
    Field percentCompleteX_UpgradableRTSLayerHudPaintable:Int
    Field percentCompleteArray_UpgradableRTSLayerHudPaintable:Int[]
    Field currentTotalDigits_UpgradableRTSLayerHudPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpgradableRTSLayerHudPaintable()
        Self.PERCENT_UpgradableRTSLayerHudPaintable = "%"
        Self.rtsLayer_UpgradableRTSLayerHudPaintable = CollidableDestroyableDamageableLayer_S.getNullInstance()
        Self.percentCompleteArray_UpgradableRTSLayerHudPaintable = CharArrayFactory_S.getInstance().getZeroCharArray()
    End Method
    

    Method jinit_UpgradableRTSLayerHudPaintable:UpgradableRTSLayerHudPaintable()
        Self.jinit_SelectionHudPaintable()
        Self.jfields_UpgradableRTSLayerHudPaintable()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Super.updateMeasurement(graphics_l)
        Local font_l:Font = graphics_l.getFont()
        Self.charHeight_UpgradableRTSLayerHudPaintable = font_l.getHeight()
        Self.charWidth_UpgradableRTSLayerHudPaintable = MyFontProcessor_S.defaultCharWidth(font_l)
    End Method
    

    Method update()
        Super.update()
        Local commonButtons_l:CommonButtons = CommonButtons(CommonButtons_S.getInstance())
        Self.costY = (Self.y + commonButtons_l.STANDARD_BUTTON_SIZE)
        Self.costY1 = ((Self.y + commonButtons_l.STANDARD_BUTTON_SIZE) - Self.charHeight_UpgradableRTSLayerHudPaintable)
        Self.percentCompleteX2_UpgradableRTSLayerHudPaintable = (Self.imageX + commonButtons_l.STANDARD_BUTTON_SIZE) - Self.charWidth_UpgradableRTSLayerHudPaintable
        Local displayInfoSingleton_l:DisplayInfoSingleton = DisplayInfoSingleton(DisplayInfoSingleton_S.getInstance())
        If displayInfoSingleton_l.getLastWidth() > 320 Then
            Self.rtsLayerCompositePaintableLateInit_UpgradableRTSLayerHudPaintable = New UpgradableWideRTSLayerPaintable.jinit_UpgradableWideRTSLayerPaintable(Self)
        Else
            Self.rtsLayerCompositePaintableLateInit_UpgradableRTSLayerHudPaintable = New RTSLayerCompositePaintable.jinit_RTSLayerCompositePaintable(Self)
        End If
    End Method
    

    Method updateSelectionInfo()
        Local rtsLayer_l:RTSLayer = jcast_UpgradableRTSLayerHudPaintable_rtslayer(Self.getRtsLayer())
        Self.rtsLayerCompositePaintableLateInit_UpgradableRTSLayerHudPaintable.update(rtsLayer_l)
        Self.setAnimationInterface(rtsLayer_l.getVerticleBuildAnimationInterface())
        Self.setName(rtsLayer_l.getName())
    End Method
    

    Method updateInfo()
        Local rtsLayer_l:RTSLayer = jcast_UpgradableRTSLayerHudPaintable_rtslayer(Self.getRtsLayer())
        Self.percentComplete_UpgradableRTSLayerHudPaintable = rtsLayer_l.getPercentComplete()
        If Self.percentComplete_UpgradableRTSLayerHudPaintable < 10 Then
            Self.percentCompleteX_UpgradableRTSLayerHudPaintable = 32
        ElseIf Self.percentComplete_UpgradableRTSLayerHudPaintable < 100 Then
            Self.percentCompleteX_UpgradableRTSLayerHudPaintable = 24
        Else
            Self.percentCompleteX_UpgradableRTSLayerHudPaintable = 16
        End If
        Self.percentCompleteArray_UpgradableRTSLayerHudPaintable = Int[](Self.getPrimitiveLongUtil().getCharArray(Self.percentComplete_UpgradableRTSLayerHudPaintable))
        Self.currentTotalDigits_UpgradableRTSLayerHudPaintable = Self.getPrimitiveLongUtil().getCurrentTotalDigits()
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paint(graphics_l)
        Self.rtsLayerCompositePaintableLateInit_UpgradableRTSLayerHudPaintable.paint(graphics_l)
        graphics_l.drawChars(Self.percentCompleteArray_UpgradableRTSLayerHudPaintable, 0, Self.currentTotalDigits_UpgradableRTSLayerHudPaintable, Self.imageX + Self.percentCompleteX_UpgradableRTSLayerHudPaintable, Self.costY, 0)
        graphics_l.drawString(Self.PERCENT_UpgradableRTSLayerHudPaintable, Self.percentCompleteX2_UpgradableRTSLayerHudPaintable, Self.costY, 0)
        Self.getAnimationInterface().paintXY(graphics_l, Self.imageX, Self.y)
    End Method
    

    Method setRtsLayer(rtsLayer_l:RTSLayer)
        Self.rtsLayer_UpgradableRTSLayerHudPaintable = rtsLayer_l
    End Method
    

    Method getRtsLayer:CollidableDestroyableDamageableLayer()
        Return Self.rtsLayer_UpgradableRTSLayerHudPaintable
    End Method
End Type

Type UpgradableRTSLayerHudPaintable_S
    Global jinst:UpgradableRTSLayerHudPaintable_S
    Field instance:UpgradableRTSLayerHudPaintable

    Function jc:UpgradableRTSLayerHudPaintable_S()
        If jinst = Null Then
            jinst = New UpgradableRTSLayerHudPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New UpgradableRTSLayerHudPaintable.jinit_UpgradableRTSLayerHudPaintable()
    End Method
    

    Function getInstance:UpgradableRTSLayerHudPaintable()
        Return UpgradableRTSLayerHudPaintable_S.jc().instance
    End Function
End Type

Function jcast_UpgradableRTSLayerHudPaintable_rtslayer:RTSLayer(o:Object)
    Return RTSLayer(o)
End Function

