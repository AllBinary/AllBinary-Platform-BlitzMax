' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses SelectionHudPaintable UpdateMyFontInterface StringUtil CollidableDestroyableDamageableLayer Font AndroidUtil Graphics BasicWeaponPart RTSLayer

Type RTSLayerHudPaintable Extends SelectionHudPaintable
    Field weaponProperties_RTSLayerHudPaintable:String[]
    Field rtsLayer_RTSLayerHudPaintable:CollidableDestroyableDamageableLayer
    Field costY:Int
    Field costY1:Int
    Field fontHeight_RTSLayerHudPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSLayerHudPaintable()
        Self.weaponProperties_RTSLayerHudPaintable = StringUtil_S.getInstance().getArrayInstance()
        Self.rtsLayer_RTSLayerHudPaintable = CollidableDestroyableDamageableLayer_S.getNullInstance()
    End Method
    

    Method jinit_RTSLayerHudPaintable:RTSLayerHudPaintable()
        Self.jinit_SelectionHudPaintable()
        Self.jfields_RTSLayerHudPaintable()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Super.updateMeasurement(graphics_l)
        Local font_l:Font = graphics_l.getFont()
        Self.fontHeight_RTSLayerHudPaintable = font_l.getHeight()
        Self.costY1 = (Self.y + ((Self.weaponProperties_RTSLayerHudPaintable.Length + 1) * Self.fontHeight_RTSLayerHudPaintable))
        If (Not AndroidUtil_S.isAndroid()) Then
            Self.costY = Self.costY1
        Else
            Self.costY = (Self.y + ((Self.weaponProperties_RTSLayerHudPaintable.Length + 2) * Self.fontHeight_RTSLayerHudPaintable))
        End If
    End Method
    

    Method updateSelectionInfo()
        Self.setName(Self.getRtsLayer().getName())
        Local partInterface:BasicWeaponPart = BasicWeaponPart(PartInterface(JR.agetO(Self.getRtsLayer().getPartInterfaceArray(), 0)))
        Self.weaponProperties_RTSLayerHudPaintable = String[](partInterface.getWeaponProperties().toStringArray())
        Self.myFontProcessor_t = Self.updateMyFontProcessor
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paint(graphics_l)
        Local size:Int = Self.weaponProperties_RTSLayerHudPaintable.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            graphics_l.drawString(Self.weaponProperties_RTSLayerHudPaintable[index], Self.textX, Self.y + ((index + 1) * Self.fontHeight_RTSLayerHudPaintable), 0)
                index :+ 1
            Wend
        End If
    End Method
    

    Method setRtsLayer(rtsLayer_l:RTSLayer)
        Self.rtsLayer_RTSLayerHudPaintable = rtsLayer_l
    End Method
    

    Method getRtsLayer:CollidableDestroyableDamageableLayer()
        Return Self.rtsLayer_RTSLayerHudPaintable
    End Method
End Type

Type RTSLayerHudPaintable_S
    Global jinst:RTSLayerHudPaintable_S
    Field instance:RTSLayerHudPaintable

    Function jc:RTSLayerHudPaintable_S()
        If jinst = Null Then
            jinst = New RTSLayerHudPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RTSLayerHudPaintable.jinit_RTSLayerHudPaintable()
    End Method
    

    Function getInstance:RTSLayerHudPaintable()
        Return RTSLayerHudPaintable_S.jc().instance
    End Function
End Type

