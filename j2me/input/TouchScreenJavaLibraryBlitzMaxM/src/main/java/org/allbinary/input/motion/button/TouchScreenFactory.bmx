' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses LogUtil TouchScreenTypesFactory TouchScreenType CommonStrings Exception StringMaker StringUtil

Type TouchScreenFactory Extends JObject
    Field logUtil_t:LogUtil
    Field touch_TouchScreenFactory:Int
    Field multiTouch_TouchScreenFactory:Int
    Field multiTouchDistinct_TouchScreenFactory:Int
    Field touchScreenType_TouchScreenFactory_t:TouchScreenType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchScreenFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.touchScreenType_TouchScreenFactory_t = TouchScreenTypesFactory_S.getInstance().NOTOUCH
    End Method
    

    Method jinit_TouchScreenFactory:TouchScreenFactory()
        Self.jfields_TouchScreenFactory()
        Try
            Self.setTouch(True)
            Self.setMultiTouch(False)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, TouchScreenFactory_S.jc().SINGLETON, commonStrings_l.GET_INSTANCE, e)
        End Try
        Return Self
    End Method
    

    Method setMultiTouch(multiTouch:Int)
        Self.multiTouch_TouchScreenFactory = multiTouch
    End Method
    

    Method isMultiTouch:Int()
        Return Self.multiTouch_TouchScreenFactory
    End Method
    

    Method setTouch(touch:Int)
        Self.touch_TouchScreenFactory = touch
    End Method
    

    Method isTouch:Int()
        Return Self.touch_TouchScreenFactory
    End Method
    

    Method setMultiTouchDistinct(multiTouchDistinct:Int)
        Self.multiTouchDistinct_TouchScreenFactory = multiTouchDistinct
    End Method
    

    Method isMultiTouchDistinct:Int()
        Return Self.multiTouchDistinct_TouchScreenFactory
    End Method
    

    Method setTouchScreenType(touchScreenType_l:TouchScreenType)
        Self.touchScreenType_TouchScreenFactory_t = touchScreenType_l
    End Method
    

    Method getTouchScreenType:TouchScreenType()
        Return Self.touchScreenType_TouchScreenFactory_t
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("TouchScreen: ")
        stringBuffer.appendboolean(Self.isTouch())
        stringBuffer.append(" MultiTouch: ")
        stringBuffer.appendboolean(Self.isMultiTouch())
        stringBuffer.append(" Distinct MultiTouch: ")
        stringBuffer.appendboolean(Self.isMultiTouchDistinct())
        stringBuffer.append(" TouchScreenType: ")
        stringBuffer.append(StringUtil_S.getInstance().toString(Self.getTouchScreenType()))
        Return stringBuffer.toString()
    End Method
End Type

Type TouchScreenFactory_S
    Global jinst:TouchScreenFactory_S
    Field SINGLETON:TouchScreenFactory

    Function jc:TouchScreenFactory_S()
        If jinst = Null Then
            jinst = New TouchScreenFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New TouchScreenFactory.jinit_TouchScreenFactory()
    End Method
    

    Function getInstance:TouchScreenFactory()
        Return TouchScreenFactory_S.jc().SINGLETON
    End Function
End Type

