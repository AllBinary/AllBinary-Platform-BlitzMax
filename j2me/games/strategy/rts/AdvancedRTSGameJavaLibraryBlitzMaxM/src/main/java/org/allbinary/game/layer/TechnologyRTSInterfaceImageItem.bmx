' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses ABCustomImageItem UpdateMyFontInterface RTSInterface PrimitiveLongUtil UpdateMyFontProcessor MyFontProcessor CharArrayFactory Image BasicColor Exception Font NullImage Graphics

Type TechnologyRTSInterfaceImageItem Extends ABCustomImageItem Implements UpdateMyFontInterface
    Field rtsInterface_TechnologyRTSInterfaceImageItem_t:RTSInterface
    Field primitiveLongUtil_TechnologyRTSInterfaceImageItem_t:PrimitiveLongUtil
    Field LEVEL_TechnologyRTSInterfaceImageItem:String
    Field COST_TechnologyRTSInterfaceImageItem:String
    Field DOLLAR_TechnologyRTSInterfaceImageItem:String
    Field myFontProcessor_TechnologyRTSInterfaceImageItem_t:MyFontProcessor
    Field costString_TechnologyRTSInterfaceImageItem:Int[]
    Field costLength_TechnologyRTSInterfaceImageItem:Int
    Field levelString_TechnologyRTSInterfaceImageItem:Int[]
    Field levelLength_TechnologyRTSInterfaceImageItem:Int
    Field adjustedCostLabelY_TechnologyRTSInterfaceImageItem:Int
    Field adjustedCostX_TechnologyRTSInterfaceImageItem:Int
    Field adjustedCostY_TechnologyRTSInterfaceImageItem:Int
    Field adjustedLevelX_TechnologyRTSInterfaceImageItem:Int
    Field adjustedLevelY_TechnologyRTSInterfaceImageItem:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TechnologyRTSInterfaceImageItem()
        Self.primitiveLongUtil_TechnologyRTSInterfaceImageItem_t = PrimitiveLongUtil_S.createPowerOfTen(10000)
        Self.LEVEL_TechnologyRTSInterfaceImageItem = "Level"
        Self.COST_TechnologyRTSInterfaceImageItem = "Cost"
        Self.DOLLAR_TechnologyRTSInterfaceImageItem = "$"
        Self.myFontProcessor_TechnologyRTSInterfaceImageItem_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.costString_TechnologyRTSInterfaceImageItem = CharArrayFactory_S.getInstance().getZeroCharArray()
        Self.levelString_TechnologyRTSInterfaceImageItem = CharArrayFactory_S.getInstance().getZeroCharArray()
    End Method
    

    Method jinit_TechnologyRTSInterfaceImageItem:TechnologyRTSInterfaceImageItem(label:String, img:Image, layout:Int, altText:String, basicColor_l:BasicColor, rtsInterface_l:RTSInterface)
        Self.jinit_ABCustomImageItem(label, img, layout, altText, basicColor_l, 0)
        Self.jfields_TechnologyRTSInterfaceImageItem()
        Self.rtsInterface_TechnologyRTSInterfaceImageItem_t = rtsInterface_l
        Self.update()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Local fontHeight:Int = font_l.getHeight()
        Local imageHeight:Int = 0
        Local image_l:Image = Self.getImage()
        If image_l <> NullImage_S.jc().NULL_IMAGE Then
            imageHeight = image_l.getHeight()
        End If
        Self.adjustedCostLabelY_TechnologyRTSInterfaceImageItem = (-Self.yOffset + imageHeight) - (3 * fontHeight)
        Self.adjustedCostY_TechnologyRTSInterfaceImageItem = (-Self.yOffset + imageHeight) - (2 * fontHeight)
        Self.adjustedCostX_TechnologyRTSInterfaceImageItem = 2 + ((Self.DOLLAR_TechnologyRTSInterfaceImageItem).Length * (fontHeight - 1))
        Self.adjustedLevelY_TechnologyRTSInterfaceImageItem = (-Self.yOffset + imageHeight) - fontHeight
        Self.adjustedLevelX_TechnologyRTSInterfaceImageItem = 2 + ((Self.LEVEL_TechnologyRTSInterfaceImageItem).Length * (fontHeight - 1))
        Self.myFontProcessor_TechnologyRTSInterfaceImageItem_t = MyFontProcessor(MyFontProcessor_S.getInstance())
    End Method
    

    Method getRtsInterface:RTSInterface()
        Return Self.rtsInterface_TechnologyRTSInterfaceImageItem_t
    End Method
    

    Method update()
        Self.costString_TechnologyRTSInterfaceImageItem = Self.primitiveLongUtil_TechnologyRTSInterfaceImageItem_t.getCharArray(Self.getRtsInterface().getUpgradeCost())
        Self.levelString_TechnologyRTSInterfaceImageItem = Self.primitiveLongUtil_TechnologyRTSInterfaceImageItem_t.getCharArray(Self.getRtsInterface().getLevel())
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.myFontProcessor_TechnologyRTSInterfaceImageItem_t.process(graphics_l)
        Super.paintXY(graphics_l, x, y)
        Local xa:Int = x + 2
        graphics_l.drawString(Self.COST_TechnologyRTSInterfaceImageItem, xa, y + Self.adjustedCostLabelY_TechnologyRTSInterfaceImageItem, 0)
        graphics_l.drawString(Self.DOLLAR_TechnologyRTSInterfaceImageItem, xa, y + Self.adjustedCostY_TechnologyRTSInterfaceImageItem, 0)
        graphics_l.drawChars(Self.costString_TechnologyRTSInterfaceImageItem, 0, Self.costLength_TechnologyRTSInterfaceImageItem, x + Self.adjustedCostX_TechnologyRTSInterfaceImageItem, y + Self.adjustedCostY_TechnologyRTSInterfaceImageItem, 0)
        graphics_l.drawString(Self.LEVEL_TechnologyRTSInterfaceImageItem, xa, y + Self.adjustedLevelY_TechnologyRTSInterfaceImageItem, 0)
        graphics_l.drawChars(Self.levelString_TechnologyRTSInterfaceImageItem, 0, Self.levelLength_TechnologyRTSInterfaceImageItem, x + Self.adjustedLevelX_TechnologyRTSInterfaceImageItem, y + Self.adjustedLevelY_TechnologyRTSInterfaceImageItem, 0)
    End Method
End Type

Type TechnologyRTSInterfaceImageItem_S
    Global jinst:TechnologyRTSInterfaceImageItem_S

    Function jc:TechnologyRTSInterfaceImageItem_S()
        If jinst = Null Then
            jinst = New TechnologyRTSInterfaceImageItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

