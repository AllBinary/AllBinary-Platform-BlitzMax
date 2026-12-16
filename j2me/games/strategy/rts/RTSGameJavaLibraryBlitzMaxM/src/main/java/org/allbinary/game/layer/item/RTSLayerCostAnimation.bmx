' Generated Code Do Not Modify
' package org.allbinary.game.layer.item
' juses Animation TechEventListenerInterface UpdateMyFontInterface LogUtil PrimitiveLongUtil Image CostLayerInterfaceFactoryInterface UpdateMyFontProcessor MyFontProcessor NullUtil Exception Font Graphics ForcedLogUtil EventStrings AllBinaryEventObject CommonStrings

Type RTSLayerCostAnimation Extends Animation Implements TechEventListenerInterface, UpdateMyFontInterface
    Field logUtil_t:LogUtil
    Field primitiveLongUtil_RTSLayerCostAnimation_t:PrimitiveLongUtil
    Field DOLLAR_RTSLayerCostAnimation:String
    Field image_RTSLayerCostAnimation_t:Image
    Field layerInterfaceFactoryInterface_RTSLayerCostAnimation:CostLayerInterfaceFactoryInterface
    Field myFontProcessor_RTSLayerCostAnimation_t:MyFontProcessor
    Field costString_RTSLayerCostAnimation:Int[]
    Field len__RTSLayerCostAnimation:Int
    Field adjustedCostX_RTSLayerCostAnimation:Int
    Field fontHeight_RTSLayerCostAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSLayerCostAnimation()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.primitiveLongUtil_RTSLayerCostAnimation_t = PrimitiveLongUtil_S.createPowerOfTen(10000)
        Self.DOLLAR_RTSLayerCostAnimation = "$"
        Self.myFontProcessor_RTSLayerCostAnimation_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.costString_RTSLayerCostAnimation = NullUtil_S.getInstance().NULL_CHAR_ARRAY
        Self.fontHeight_RTSLayerCostAnimation = 0
    End Method
    

    Method jinit_RTSLayerCostAnimation:RTSLayerCostAnimation(image_l:Image, layerInterfaceFactoryInterface:CostLayerInterfaceFactoryInterface)
        Self.jinit_Animation()
        Self.jfields_RTSLayerCostAnimation()
        Self.image_RTSLayerCostAnimation_t = image_l
        Self.layerInterfaceFactoryInterface_RTSLayerCostAnimation = layerInterfaceFactoryInterface
        Self.update()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.fontHeight_RTSLayerCostAnimation = font_l.getHeight()
        Self.adjustedCostX_RTSLayerCostAnimation = font_l.stringWidth(Self.DOLLAR_RTSLayerCostAnimation)
        Self.myFontProcessor_RTSLayerCostAnimation_t = MyFontProcessor(MyFontProcessor_S.getInstance())
    End Method
    

    Method onEvent(event:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onTechEvent(event:AllBinaryEventObject)
        Try
            Self.update()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "onTechEvent", e)
        End Try
    End Method
    

    Method update()
        Self.len__RTSLayerCostAnimation = 0
        Self.costString_RTSLayerCostAnimation = Self.primitiveLongUtil_RTSLayerCostAnimation_t.getCharArray(Self.layerInterfaceFactoryInterface_RTSLayerCostAnimation.getCost())
        Self.len__RTSLayerCostAnimation = Self.primitiveLongUtil_RTSLayerCostAnimation_t.getCurrentTotalDigits()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.myFontProcessor_RTSLayerCostAnimation_t.process(graphics_l)
        Super.paintXY(graphics_l, x, y)
        Local adjustedCostY:Int = Self.image_RTSLayerCostAnimation_t.getHeight() - Self.fontHeight_RTSLayerCostAnimation
        Local xa:Int = x + 2
        graphics_l.drawString(Self.DOLLAR_RTSLayerCostAnimation, xa, y + adjustedCostY, 0)
        graphics_l.drawChars(Self.costString_RTSLayerCostAnimation, 0, Self.len__RTSLayerCostAnimation, x + Self.adjustedCostX_RTSLayerCostAnimation, y + adjustedCostY, 0)
    End Method
End Type

Type RTSLayerCostAnimation_S
    Global jinst:RTSLayerCostAnimation_S

    Function jc:RTSLayerCostAnimation_S()
        If jinst = Null Then
            jinst = New RTSLayerCostAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

