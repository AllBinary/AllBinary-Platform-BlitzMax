' Generated Code Do Not Modify
' package org.allbinary.android.api5
' juses ActivityFractureUtilAPI1 TouchScreenFactory TouchScreenTypeFactory CommonStrings PreLogUtil Activity

Type ActivityFractureUtilAPI5 Extends ActivityFractureUtilAPI1
    Field FEATURE_TOUCHSCREEN_MULTITOUCH_ActivityFractureUtilAPI5:String
    Field FEATURE_TOUCHSCREEN_ActivityFractureUtilAPI5:String
    Field FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT_ActivityFractureUtilAPI5:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ActivityFractureUtilAPI5()
        Self.FEATURE_TOUCHSCREEN_MULTITOUCH_ActivityFractureUtilAPI5 = "android.hardware.touchscreen.multitouch"
        Self.FEATURE_TOUCHSCREEN_ActivityFractureUtilAPI5 = "android.hardware.touchscreen"
        Self.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT_ActivityFractureUtilAPI5 = "android.hardware.touchscreen.multitouch.distinct"
    End Method

    Method jinit_ActivityFractureUtilAPI5:ActivityFractureUtilAPI5()
        Self.jinit_ActivityFractureUtilAPI1()
        Self.jfields_ActivityFractureUtilAPI5()
        Return Self
    End Method
    

    Method process(activity_l:Activity)
        Local touchScreenFactory_l:TouchScreenFactory = TouchScreenFactory_S.getInstance()
        Local touchScreenTypeFactory_l:TouchScreenTypeFactory = TouchScreenTypeFactory_S.getInstance()
        touchScreenFactory_l.setTouch(Self.isTouch(activity_l))
        touchScreenFactory_l.setMultiTouch(Self.isMultiTouch(activity_l))
        touchScreenFactory_l.setMultiTouchDistinct(Self.isMultiTouchDistinct(activity_l))
        touchScreenTypeFactory_l.update(activity_l)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        PreLogUtil_S.put(touchScreenFactory_l.toString(), Self, commonStrings_l.PROCESS)
    End Method
    

    Method isTouch:Int(activity_l:Activity)
        Return Self.isFeature(activity_l, Self.FEATURE_TOUCHSCREEN_ActivityFractureUtilAPI5)
    End Method
    

    Method isMultiTouch:Int(activity_l:Activity)
        Return Self.isFeature(activity_l, Self.FEATURE_TOUCHSCREEN_MULTITOUCH_ActivityFractureUtilAPI5)
    End Method
    

    Method isMultiTouchDistinct:Int(activity_l:Activity)
        Return Self.isFeature(activity_l, Self.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT_ActivityFractureUtilAPI5)
    End Method
    

    Method isFeature:Int(activity_l:Activity, property:String)
        Return activity_l.getPackageManager().hasSystemFeature(property)
    End Method
End Type

Type ActivityFractureUtilAPI5_S
    Global jinst:ActivityFractureUtilAPI5_S
    Field instance5:ActivityFractureUtilAPI5

    Function jc:ActivityFractureUtilAPI5_S()
        If jinst = Null Then
            jinst = New ActivityFractureUtilAPI5_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance5 = New ActivityFractureUtilAPI5.jinit_ActivityFractureUtilAPI5()
    End Method
    

    Function getInstance:ActivityFractureUtilAPI5()
        Return ActivityFractureUtilAPI5_S.jc().instance5
    End Function
End Type

