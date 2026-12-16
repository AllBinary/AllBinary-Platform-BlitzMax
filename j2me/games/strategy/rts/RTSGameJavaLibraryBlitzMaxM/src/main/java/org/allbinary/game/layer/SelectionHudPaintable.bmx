' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses InitUpdatePaintable UpdateMyFontInterface CommonButtons PrimitiveLongUtil UpdateMyFontProcessor MyFontProcessor BasicColorFactory BasicColor StringUtil NullAnimationFactory Animation Font Graphics TouchButtonLocationHelper DisplayInfoSingleton

Type SelectionHudPaintable Extends InitUpdatePaintable Implements UpdateMyFontInterface
    Field y:Int
    Field primitiveLongUtil_SelectionHudPaintable_t:PrimitiveLongUtil
    Field updateMyFontProcessor:MyFontProcessor
    Field myFontProcessor_t:MyFontProcessor
    Field x_SelectionHudPaintable:Int
    Field textX:Int
    Field imageX:Int
    Field basicColor_SelectionHudPaintable_t:BasicColor
    Field color_SelectionHudPaintable:Int
    Field width_SelectionHudPaintable:Int
    Field height_SelectionHudPaintable:Int
    Field name_SelectionHudPaintable:String
    Field animationInterface_SelectionHudPaintable:Animation
    Field backgroundColor_SelectionHudPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SelectionHudPaintable()
        Self.y = CommonButtons_S.getInstance().STANDARD_BUTTON_SIZE + 17
        Self.updateMyFontProcessor = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
        Self.basicColor_SelectionHudPaintable_t = BasicColorFactory_S.getInstance().BLACK
        Self.name_SelectionHudPaintable = StringUtil_S.getInstance().EMPTY_STRING
        Self.animationInterface_SelectionHudPaintable = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
        Self.backgroundColor_SelectionHudPaintable = BasicColorFactory_S.getInstance().GREY.intValue()
    End Method
    

    Method jinit_SelectionHudPaintable:SelectionHudPaintable()
        Self.jinit_InitUpdatePaintable()
        Self.jfields_SelectionHudPaintable()
        Self.update()
        Self.primitiveLongUtil_SelectionHudPaintable_t = PrimitiveLongUtil(PrimitiveLongUtil_S.createPowerOfTen(10000))
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local commonButtons_l:CommonButtons = CommonButtons(CommonButtons_S.getInstance())
        Local font_l:Font = graphics_l.getFont()
        Self.setHeight(commonButtons_l.STANDARD_BUTTON_SIZE + font_l.getHeight())
        Self.myFontProcessor_t = MyFontProcessor(MyFontProcessor_S.getInstance())
    End Method
    

    Method update()
        Local commonButtons_l:CommonButtons = CommonButtons(CommonButtons_S.getInstance())
        Local touchButtonLocationHelper_l:TouchButtonLocationHelper = New TouchButtonLocationHelper.jinit_TouchButtonLocationHelper()
        Local displayInfoSingleton_l:DisplayInfoSingleton = DisplayInfoSingleton(DisplayInfoSingleton_S.getInstance())
        Self.x_SelectionHudPaintable = commonButtons_l.STANDARD_BUTTON_SIZE + touchButtonLocationHelper_l.getColumnsRemainderHalf()
        Self.textX = Self.getX() + 4
        Self.width_SelectionHudPaintable = displayInfoSingleton_l.getLastWidth() - (Self.getX() * 2)
        Self.imageX = (Self.getWidth() + touchButtonLocationHelper_l.getColumnsRemainderHalf()) - 10
        Self.myFontProcessor_t = Self.updateMyFontProcessor
    End Method
    

    Method updateSelectionInfo()
    End Method
    

    Method updateInfo()
    End Method
    

    Method getPrimitiveLongUtil:PrimitiveLongUtil()
        Return Self.primitiveLongUtil_SelectionHudPaintable_t
    End Method
    

    Method setAnimationInterface(animationInterface:Animation)
        Self.animationInterface_SelectionHudPaintable = animationInterface
    End Method
    

    Method getAnimationInterface:Animation()
        Return Self.animationInterface_SelectionHudPaintable
    End Method
    

    Method setName(name:String)
        Self.name_SelectionHudPaintable = name
    End Method
    

    Method getName:String()
        Return Self.name_SelectionHudPaintable
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_SelectionHudPaintable_t = basicColor_l
        Self.setColor(basicColor_l.intValue())
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_SelectionHudPaintable_t
    End Method
    

    Method setColor(color:Int)
        Self.color_SelectionHudPaintable = color
    End Method
    

    Method getColor:Int()
        Return Self.color_SelectionHudPaintable
    End Method
    

    Method getWidth:Int()
        Return Self.width_SelectionHudPaintable
    End Method
    

    Method setHeight(height:Int)
        Self.height_SelectionHudPaintable = height
    End Method
    

    Method getHeight:Int()
        Return Self.height_SelectionHudPaintable
    End Method
    

    Method getX:Int()
        Return Self.x_SelectionHudPaintable
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_t.process(graphics_l)
        graphics_l.setColor(Self.backgroundColor_SelectionHudPaintable)
        graphics_l.drawRect(Self.getX(), Self.y, Self.getWidth(), Self.getHeight())
        graphics_l.setColor(Self.getColor())
        graphics_l.drawString(Self.getName(), Self.textX, Self.y, 0)
    End Method
End Type

Type SelectionHudPaintable_S
    Global jinst:SelectionHudPaintable_S

    Function jc:SelectionHudPaintable_S()
        If jinst = Null Then
            jinst = New SelectionHudPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

