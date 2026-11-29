' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses CommonStrings TouchScreenFactory TouchScreenTypesFactory Configuration PreLogUtil Activity

Type TouchScreenTypeFactory Extends JObject

    Method jinit_TouchScreenTypeFactory:TouchScreenTypeFactory()
        Return Self
    End Method
    

    Method update(activity_l:Activity)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local touchScreenFactory_l:TouchScreenFactory = TouchScreenFactory_S.getInstance()
        Local touchScreenTypesFactory_l:TouchScreenTypesFactory = TouchScreenTypesFactory_S.getInstance()
        Local configuration_l:Configuration = activity_l.getResources().getConfiguration()
        Local touchScreen:Int = configuration_l.touchscreen
        If touchScreen = Configuration_S.jc().TOUCHSCREEN_FINGER Then
            touchScreenFactory_l.setTouchScreenType(touchScreenTypesFactory_l.FINGER)
            If (Not touchScreenFactory_l.isTouch()) Then
                PreLogUtil_S.put("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", Self, commonStrings_l.PROCESS)
                touchScreenFactory_l.setTouch(True)
            End If
        ElseIf touchScreen = Configuration_S.jc().TOUCHSCREEN_STYLUS Then
            touchScreenFactory_l.setTouchScreenType(touchScreenTypesFactory_l.STYLUS)
            If (Not touchScreenFactory_l.isTouch()) Then
                PreLogUtil_S.put("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", Self, commonStrings_l.PROCESS)
                touchScreenFactory_l.setTouch(True)
            End If
        ElseIf touchScreen = Configuration_S.jc().TOUCHSCREEN_NOTOUCH Then
            touchScreenFactory_l.setTouchScreenType(touchScreenTypesFactory_l.NOTOUCH)
        ElseIf touchScreen = Configuration_S.jc().TOUCHSCREEN_UNDEFINED Then
            touchScreenFactory_l.setTouchScreenType(touchScreenTypesFactory_l.UNDEFINED)
        End If
    End Method
End Type

Type TouchScreenTypeFactory_S
    Global jinst:TouchScreenTypeFactory_S
    Field instance:TouchScreenTypeFactory

    Function jc:TouchScreenTypeFactory_S()
        If jinst = Null Then
            jinst = New TouchScreenTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TouchScreenTypeFactory.jinit_TouchScreenTypeFactory()
    End Method
    

    Function getInstance:TouchScreenTypeFactory()
        Return TouchScreenTypeFactory_S.jc().instance
    End Function
End Type

