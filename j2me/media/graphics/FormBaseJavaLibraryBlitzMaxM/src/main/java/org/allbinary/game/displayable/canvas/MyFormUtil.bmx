' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses LogUtil CommonStrings RectangleFactory Rectangle Font DisplayInfoSingleton Features OpenGLFeatureFactory SWTJOGLProcessor MyFontProcessor PointFactory Graphics

Type MyFormUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_MyFormUtil_t:CommonStrings
    Field popupMenuRectangle_MyFormUtil:Rectangle

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MyFormUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_MyFormUtil_t = CommonStrings_S.getInstance()
        Self.popupMenuRectangle_MyFormUtil = RectangleFactory_S.jc().SINGLETON
    End Method

    Method jinit_MyFormUtil:MyFormUtil()
        Self.jfields_MyFormUtil()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local features_l:Features = Features_S.getInstance()
        Local isOpenGL:Int = features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)
        Local TOTAL_CHAR_WIDTH:Int = JR.iifI(SWTJOGLProcessor_S.getInstance().isJOGL() And isOpenGL, 2, 3)
        Local width:Int = MyFontProcessor_S.defaultStringWidth(font_l, TOTAL_CHAR_WIDTH)
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        If displayInfo.getLastHeight() < 320 Then
            Local jhaN77774:GPoint = pointFactory_l.createXY(0, 25); Self.popupMenuRectangle_MyFormUtil = New Rectangle.jinit_Rectangle(jhaN77774, width, (font_l.getHeight() * 4) + 2)
        Else
            Local jhaN77647:GPoint = pointFactory_l.createXY(0, displayInfo.getLastHalfHeight() - 70); Self.popupMenuRectangle_MyFormUtil = New Rectangle.jinit_Rectangle(jhaN77647, width, (font_l.getHeight() * 5))
        End If
    End Method
    

    Method getPopupMenuRectangle:Rectangle()
        Return Self.popupMenuRectangle_MyFormUtil
    End Method
End Type

Type MyFormUtil_S
    Global jinst:MyFormUtil_S
    Field instance:MyFormUtil

    Function jc:MyFormUtil_S()
        If jinst = Null Then
            jinst = New MyFormUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MyFormUtil.jinit_MyFormUtil()
    End Method
    

    Function getInstance:MyFormUtil()
        Return MyFormUtil_S.jc().instance
    End Function
End Type

