' Generated Code Do Not Modify
' package org.allbinary.game.part
' juses PartInterface UpdateMyFontInterface CountedPickedUpLayerInterfaceFactory UpdateMyFontProcessor MyFontProcessor NullAnimationFactory Animation NullUtil PrimitiveLongUtil Font Graphics Exception AllBinaryLayer ABHashtable

Type CountedLayerInterfaceFactoryPart Extends JObject Implements PartInterface, UpdateMyFontInterface
    Field updateMyFontProcessor_CountedLayerInterfaceFactoryPart:MyFontProcessor
    Field myFontProcessor_CountedLayerInterfaceFactoryPart_t:MyFontProcessor
    Field animationInterface_CountedLayerInterfaceFactoryPart:Animation
    Field total_CountedLayerInterfaceFactoryPart:Int
    Field totalString_CountedLayerInterfaceFactoryPart:Int[]
    Field xOffset_CountedLayerInterfaceFactoryPart:Int
    Field countedPickedUpLayerInterfaceFactory_CountedLayerInterfaceFactoryPart_t:CountedPickedUpLayerInterfaceFactory
    Field primitiveLongUtil_CountedLayerInterfaceFactoryPart_t:PrimitiveLongUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CountedLayerInterfaceFactoryPart()
        Self.updateMyFontProcessor_CountedLayerInterfaceFactoryPart = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_CountedLayerInterfaceFactoryPart_t = Self.updateMyFontProcessor_CountedLayerInterfaceFactoryPart
        Self.animationInterface_CountedLayerInterfaceFactoryPart = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
        Self.totalString_CountedLayerInterfaceFactoryPart = NullUtil_S.getInstance().NULL_CHAR_ARRAY
        Self.countedPickedUpLayerInterfaceFactory_CountedLayerInterfaceFactoryPart_t = CountedPickedUpLayerInterfaceFactory_S.jc().NULL_COUNTED_PICKUP_LAYER_FACTORY
    End Method
    

    Method jinit_CountedLayerInterfaceFactoryPart:CountedLayerInterfaceFactoryPart(total:Int, countedPickedUpLayerInterfaceFactory_l:CountedPickedUpLayerInterfaceFactory)
        Self.jfields_CountedLayerInterfaceFactoryPart()
        Self.primitiveLongUtil_CountedLayerInterfaceFactoryPart_t = PrimitiveLongUtil_S.createPowerOfTen(1000)
        Self.init(total, countedPickedUpLayerInterfaceFactory_l)
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.setXOffset(font_l.charsWidth(Self.totalString_CountedLayerInterfaceFactoryPart, 0, Self.primitiveLongUtil_CountedLayerInterfaceFactoryPart_t.getCurrentTotalDigits()) + (font_l.getSize() Sar 1))
        Self.myFontProcessor_CountedLayerInterfaceFactoryPart_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method init(total:Int, countedPickedUpLayerInterfaceFactory_l:CountedPickedUpLayerInterfaceFactory)
        Self.setCountedPickedUpLayerInterfaceFactory(countedPickedUpLayerInterfaceFactory_l)
        Self.total_CountedLayerInterfaceFactoryPart = total
    End Method
    

    Method getInstance:AllBinaryLayer(hashtable:ABHashtable, x:Int, y:Int, z:Int)
        If Self.total_CountedLayerInterfaceFactoryPart > 0 Then
            Self.setTotal(Self.total_CountedLayerInterfaceFactoryPart - 1)
            Return Self.getCountedPickedUpLayerInterfaceFactory().getNextInstance(hashtable, x, y, z)
        Else
            Throw New Exception.jinit_Exception("No more left. Could use a listener to automatically remove")
        End If
        Return Null
    End Method
    

    Method getTotal:Int()
        Return Self.total_CountedLayerInterfaceFactoryPart
    End Method
    

    Method setTotal(total:Int)
        Self.total_CountedLayerInterfaceFactoryPart = total
        Self.totalString_CountedLayerInterfaceFactoryPart = Self.primitiveLongUtil_CountedLayerInterfaceFactoryPart_t.getCharArray(total)
        Self.myFontProcessor_CountedLayerInterfaceFactoryPart_t = Self.updateMyFontProcessor_CountedLayerInterfaceFactoryPart
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_CountedLayerInterfaceFactoryPart_t.process(graphics_l)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
    

    Method getAnimationInterface:Animation()
        Return Self.animationInterface_CountedLayerInterfaceFactoryPart
    End Method
    

    Method setAnimationInterface(animationInterface:Animation)
        Self.animationInterface_CountedLayerInterfaceFactoryPart = animationInterface
    End Method
    

    Method getXOffset:Int()
        Return Self.xOffset_CountedLayerInterfaceFactoryPart
    End Method
    

    Method setXOffset(totalStringWidth:Int)
        Self.xOffset_CountedLayerInterfaceFactoryPart = totalStringWidth
    End Method
    

    Method getTotalString:Int[]()
        Return Self.totalString_CountedLayerInterfaceFactoryPart
    End Method
    

    Method getCountedPickedUpLayerInterfaceFactory:CountedPickedUpLayerInterfaceFactory()
        Return Self.countedPickedUpLayerInterfaceFactory_CountedLayerInterfaceFactoryPart_t
    End Method
    

    Method setCountedPickedUpLayerInterfaceFactory(countedPickedUpLayerInterfaceFactory_l:CountedPickedUpLayerInterfaceFactory)
        Self.countedPickedUpLayerInterfaceFactory_CountedLayerInterfaceFactoryPart_t = countedPickedUpLayerInterfaceFactory_l
    End Method
End Type

Type CountedLayerInterfaceFactoryPart_S
    Global jinst:CountedLayerInterfaceFactoryPart_S
    Field NULL_COUNTED_LAYER_INTERFACE_FACTORY:CountedLayerInterfaceFactoryPart

    Function jc:CountedLayerInterfaceFactoryPart_S()
        If jinst = Null Then
            jinst = New CountedLayerInterfaceFactoryPart_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_COUNTED_LAYER_INTERFACE_FACTORY = New CountedLayerInterfaceFactoryPart.jinit_CountedLayerInterfaceFactoryPart(0, CountedPickedUpLayerInterfaceFactory_S.jc().NULL_COUNTED_PICKUP_LAYER_FACTORY)
    End Method
End Type

