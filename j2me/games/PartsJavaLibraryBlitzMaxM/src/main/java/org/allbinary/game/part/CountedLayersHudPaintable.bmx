' Generated Code Do Not Modify
' package org.allbinary.game.part
' juses PaintableInterface UpdateMyFontInterface DisplayInfoSingleton PartInterface UpdateMyFontProcessor MyFontProcessor Font Graphics CountedLayerInterfaceFactoryPart PickedUpLayerInterfaceFactoryInterface AllBinaryLayer

Type CountedLayersHudPaintable Extends JObject Implements PaintableInterface, UpdateMyFontInterface
    Field displayInfoSingleton_CountedLayersHudPaintable_t:DisplayInfoSingleton
    Field partInterfaceArray_CountedLayersHudPaintable:PartInterface[]
    Field countedTotalStringColor_CountedLayersHudPaintable:Int
    Field countedPartsBorder_CountedLayersHudPaintable:Int
    Field startIndex_CountedLayersHudPaintable:Int
    Field dropSize_CountedLayersHudPaintable:Int
    Field myFontProcessor_CountedLayersHudPaintable_t:MyFontProcessor
    Field height_CountedLayersHudPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CountedLayersHudPaintable()
        Self.displayInfoSingleton_CountedLayersHudPaintable_t = DisplayInfoSingleton_S.getInstance()
        Self.myFontProcessor_CountedLayersHudPaintable_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
    End Method
    

    Method jinit_CountedLayersHudPaintable:CountedLayersHudPaintable(partInterfaceArray:PartInterface[], dropSize:Int, startIndex:Int, countedTotalStringColor:Int, countedPartsBorder:Int)
        Self.jfields_CountedLayersHudPaintable()
        Self.partInterfaceArray_CountedLayersHudPaintable = partInterfaceArray
        Self.startIndex_CountedLayersHudPaintable = startIndex
        Self.countedTotalStringColor_CountedLayersHudPaintable = countedTotalStringColor
        Self.countedPartsBorder_CountedLayersHudPaintable = countedPartsBorder
        Self.dropSize_CountedLayersHudPaintable = dropSize
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.height_CountedLayersHudPaintable = font_l.getHeight()
        If Self.dropSize_CountedLayersHudPaintable > font_l.getHeight() Then
            Self.height_CountedLayersHudPaintable = Self.dropSize_CountedLayersHudPaintable
        End If
        If CountedLayersHudPaintable_S.jc().XXStringWidth = 0 Then
            Local XXString:String = "XX"
            CountedLayersHudPaintable_S.jc().XXStringWidth = font_l.stringWidth(XXString)
        End If
        Self.myFontProcessor_CountedLayersHudPaintable_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_CountedLayersHudPaintable_t.process(graphics_l)
        Local lastWidth:Int = Self.displayInfoSingleton_CountedLayersHudPaintable_t.getLastWidth()
        Local widthEdge:Int = lastWidth - Self.dropSize_CountedLayersHudPaintable
        Local size:Int = Self.partInterfaceArray_CountedLayersHudPaintable.Length
        Local count:Int = 0
        Local y:Int = 0
        Local countedLayerInterfaceFactory:CountedLayerInterfaceFactoryPart
        Local pickedUpLayerInterfaceFactoryInterface_l:PickedUpLayerInterfaceFactoryInterface
        Local layerInterface:AllBinaryLayer
        Local charArray:Int[]
        If 1 Then
            Local index:Int = Self.startIndex_CountedLayersHudPaintable
            #jl1
            While index < size
            countedLayerInterfaceFactory = CountedLayerInterfaceFactoryPart(Self.partInterfaceArray_CountedLayersHudPaintable[index])
            If countedLayerInterfaceFactory.getTotal() > 0 Then
                pickedUpLayerInterfaceFactoryInterface_l = countedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory()
                layerInterface = pickedUpLayerInterfaceFactoryInterface_l.getIconLayer()
                y = 40 + (count * Self.height_CountedLayersHudPaintable)
                layerInterface.setPosition(widthEdge, y, layerInterface.getZP())
                layerInterface.paint(graphics_l)
                graphics_l.setColor(Self.countedTotalStringColor_CountedLayersHudPaintable)
                countedLayerInterfaceFactory.paint(graphics_l)
                charArray = countedLayerInterfaceFactory.getTotalString()
                graphics_l.drawChars(charArray, 0, charArray.Length, widthEdge - countedLayerInterfaceFactory.getXOffset(), y, 0)
                count :+ 1
            End If
                index :+ 1
            Wend
        End If
        If count > 0 Then
            graphics_l.setColor(Self.countedPartsBorder_CountedLayersHudPaintable)
            graphics_l.drawRect(lastWidth - (CountedLayersHudPaintable_S.jc().XXStringWidth + Self.dropSize_CountedLayersHudPaintable), 40, CountedLayersHudPaintable_S.jc().XXStringWidth + Self.dropSize_CountedLayersHudPaintable, (count * Self.height_CountedLayersHudPaintable) + 3)
        End If
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
End Type

Type CountedLayersHudPaintable_S
    Global jinst:CountedLayersHudPaintable_S
    Field XXStringWidth:Int

    Function jc:CountedLayersHudPaintable_S()
        If jinst = Null Then
            jinst = New CountedLayersHudPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.XXStringWidth = 0
    End Method
End Type

