' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Paintable UpdateMyFontInterface BasicColorSetUtil DrawVerticalStringUtil BasicColor UpdateMyFontProcessor MyFontProcessor Rectangle Animation J2MEUtil RectangleFilledAnimation BasicColorFactory NullAnimationFactory Exception Font Features OpenGLFeatureFactory AndroidUtil SWTUtil OpenGLFeatureUtil SWTJOGLProcessor Graphics GPoint

Type BasicPopupMenuPaintable Extends Paintable Implements UpdateMyFontInterface
    Field basicSetColorUtil:BasicColorSetUtil
    Field drawStringUtil_BasicPopupMenuPaintable:DrawVerticalStringUtil
    Field label_BasicPopupMenuPaintable:String
    Field foregroundBasicColor_BasicPopupMenuPaintable:BasicColor
    Field myFontProcessor_BasicPopupMenuPaintable_t:MyFontProcessor
    Field rectangle_BasicPopupMenuPaintable_t:Rectangle
    Field BORDER_BasicPopupMenuPaintable:Int
    Field heightOffset_BasicPopupMenuPaintable:Int
    Field offset_BasicPopupMenuPaintable:Int
    Field animationInterface_BasicPopupMenuPaintable:Animation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicPopupMenuPaintable()
        Self.basicSetColorUtil = BasicColorSetUtil_S.getInstance()
        Self.drawStringUtil_BasicPopupMenuPaintable = DrawVerticalStringUtil_S.getInstance()
        Self.myFontProcessor_BasicPopupMenuPaintable_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
    End Method
    

    Method jinit_BasicPopupMenuPaintable:BasicPopupMenuPaintable(rectangle_l:Rectangle, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_Paintable()
        Self.jfields_BasicPopupMenuPaintable()
        Self.foregroundBasicColor_BasicPopupMenuPaintable = foregroundBasicColor
        Self.label_BasicPopupMenuPaintable = BasicPopupMenuPaintable_S.jc().NAME
        Self.rectangle_BasicPopupMenuPaintable_t = rectangle_l
        If J2MEUtil_S.isJ2ME() Or J2MEUtil_S.isHTML() Then
            Self.animationInterface_BasicPopupMenuPaintable = Animation(NullAnimationFactory_S.getFactoryInstance().getInstance(0))
        Else
            Local jhaN77690:Int = Self.rectangle_BasicPopupMenuPaintable_t.getWidth(); Local jhaN77709:Int = Self.rectangle_BasicPopupMenuPaintable_t.getHeight(); Self.animationInterface_BasicPopupMenuPaintable = New RectangleFilledAnimation.jinit_RectangleFilledAnimation(jhaN77690, jhaN77709, BasicColorFactory_S.getInstance().TRANSPARENT_GREY)
        End If
        Self.init(rectangle_l)
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Local features_l:Features = Features_S.getInstance()
        Local isOpenGL:Int = features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)
        Self.drawStringUtil_BasicPopupMenuPaintable.updateMeasurement(graphics_l, Self.label_BasicPopupMenuPaintable)
        Local BORDER:Int = 0
        If J2MEUtil_S.isHTML() Or isOpenGL Then
            BORDER = MyFontProcessor_S.defaultCharWidth(font_l) / 2
        ElseIf (AndroidUtil_S.isAndroid() Or J2MEUtil_S.isJ2SE()) Or SWTUtil_S.jc().isSWT Then
            BORDER = MyFontProcessor_S.defaultCharWidth(font_l)
        Else
            BORDER = MyFontProcessor_S.defaultCharWidth(font_l) * 2
        End If
        Self.BORDER_BasicPopupMenuPaintable = BORDER
        Self.heightOffset_BasicPopupMenuPaintable = Self.rectangle_BasicPopupMenuPaintable_t.getHeight() - (font_l.getHeight() * (BasicPopupMenuPaintable_S.jc().NAME).Length)
        If OpenGLFeatureUtil_S.getInstance().isAnyThreed() Then
            Self.heightOffset_BasicPopupMenuPaintable :- font_l.getHeight() + 2
            If AndroidUtil_S.isAndroid() Then
                Self.heightOffset_BasicPopupMenuPaintable = font_l.getHeight()
            Else
                Self.heightOffset_BasicPopupMenuPaintable :- font_l.getHeight() + 2
            End If
        End If
        Self.offset_BasicPopupMenuPaintable = (Self.heightOffset_BasicPopupMenuPaintable Sar 1) + (JR.iifI(SWTJOGLProcessor_S.getInstance().isJOGL(), 4, 0))
        Self.myFontProcessor_BasicPopupMenuPaintable_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method init(rectangle_l:Rectangle)
        Self.rectangle_BasicPopupMenuPaintable_t = rectangle_l
        Local width:Int = Self.rectangle_BasicPopupMenuPaintable_t.getWidth()
        Local height:Int = Self.rectangle_BasicPopupMenuPaintable_t.getHeight()
        If J2MEUtil_S.isJ2ME() Or J2MEUtil_S.isHTML() Then
        Else
            Local rectangleFilledAnimation_l:RectangleFilledAnimation = RectangleFilledAnimation(Self.animationInterface_BasicPopupMenuPaintable)
            rectangleFilledAnimation_l.setWidth(width)
            rectangleFilledAnimation_l.setHeight(height)
        End If
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_BasicPopupMenuPaintable_t.process(graphics_l)
        Local point:GPoint = Self.rectangle_BasicPopupMenuPaintable_t.getPoint()
        Local x:Int = point.getX()
        Local y:Int = point.getY()
        Local width:Int = Self.rectangle_BasicPopupMenuPaintable_t.getWidth()
        Local height:Int = Self.rectangle_BasicPopupMenuPaintable_t.getHeight()
        Self.animationInterface_BasicPopupMenuPaintable.paintXY(graphics_l, x, y)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.foregroundBasicColor_BasicPopupMenuPaintable)
        Self.drawStringUtil_BasicPopupMenuPaintable.paintVerticle(graphics_l, Self.label_BasicPopupMenuPaintable, x + Self.BORDER_BasicPopupMenuPaintable, y + Self.offset_BasicPopupMenuPaintable, 0)
        graphics_l.drawRect(x, y, width, height)
    End Method
End Type

Type BasicPopupMenuPaintable_S
    Global jinst:BasicPopupMenuPaintable_S
    Field NAME:String

    Function jc:BasicPopupMenuPaintable_S()
        If jinst = Null Then
            jinst = New BasicPopupMenuPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "MENU"
    End Method
End Type

