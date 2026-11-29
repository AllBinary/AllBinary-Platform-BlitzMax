' Generated Code Do Not Modify
' package org.allbinary.time
' juses Calendar TimeTypeUtil Assertions

Type TimeTypeTest Extends JObject

    Method jinit_TimeTypeTest:TimeTypeTest()
        Return Self
    End Method
    

    Method isNight_returnsTrue_for_hours_less_than_6()
        #jl1
        For Local h:Int = EachIn [Int(0), Int(1), Int(2), Int(3), Int(4), Int(5)]
            Local util:TimeTypeUtil = New TimeTypeTest_TestableTimeTypeUtil.jinit_TimeTypeTest_TestableTimeTypeUtil(h)
            Assertions_S.assertTrue(util.isNight(), "Expected night for hour=" + String(h))
        Next
    End Method
    

    Method isNight_returnsTrue_for_hours_greater_than_18()
        #jl2
        For Local h:Int = EachIn [Int(19), Int(20), Int(21), Int(22), Int(23)]
            Local util:TimeTypeUtil = New TimeTypeTest_TestableTimeTypeUtil.jinit_TimeTypeTest_TestableTimeTypeUtil(h)
            Assertions_S.assertTrue(util.isNight(), "Expected night for hour=" + String(h))
        Next
    End Method
    

    Method isNight_returnsFalse_for_boundary_hours_6_and_18()
        #jl3
        For Local h:Int = EachIn [Int(6), Int(18)]
            Local util:TimeTypeUtil = New TimeTypeTest_TestableTimeTypeUtil.jinit_TimeTypeTest_TestableTimeTypeUtil(h)
            Assertions_S.assertFalse(util.isNight(), "Expected day for boundary hour=" + String(h))
        Next
    End Method
    

    Method getNightOrDay_returns_expected_label()
        Local nightUtil:TimeTypeUtil = New TimeTypeTest_TestableTimeTypeUtil.jinit_TimeTypeTest_TestableTimeTypeUtil(0)
        Assertions_S.assertEquals(nightUtil.NIGHT, nightUtil.getNightOrDay())
        Local dayUtil:TimeTypeUtil = New TimeTypeTest_TestableTimeTypeUtil.jinit_TimeTypeTest_TestableTimeTypeUtil(12)
        Assertions_S.assertEquals(dayUtil.DAY, dayUtil.getNightOrDay())
    End Method
    

    Method getHourOfDay_long_converts_epoch_to_local_hour()
        Local util:TimeTypeUtil = New TimeTypeUtil.jinit_TimeTypeUtil()
        #jl4
        For Local h:Int = EachIn [Int(0), Int(6), Int(12), Int(18), Int(23)]
            Local millis:Long = TimeTypeTest_S.millisForHourLocal(h)
            Assertions_S.assertEquals(h, util.getHourOfDay(millis), "Hour mismatch for h=" + String(h))
        Next
    End Method
    

    Method isNight_long_expected_ranges()
        Local util:TimeTypeUtil = New TimeTypeUtil.jinit_TimeTypeUtil()
        #jl5
        For Local h:Int = EachIn [Int(0), Int(1), Int(2), Int(3), Int(4), Int(5), Int(19), Int(20), Int(21), Int(22), Int(23)]
            Local millis:Long = TimeTypeTest_S.millisForHourLocal(h)
            Assertions_S.assertTrue(util.isNight(millis), "Expected night for hour=" + String(h))
        Next
        #jl6
        For Local h:Int = EachIn [Int(6), Int(7), Int(12), Int(18)]
            Local millis:Long = TimeTypeTest_S.millisForHourLocal(h)
            Assertions_S.assertFalse(util.isNight(millis), "Expected day for hour=" + String(h))
        Next
    End Method
    

    Method getNightOrDay_long_consistency()
        Local util:TimeTypeUtil = New TimeTypeUtil.jinit_TimeTypeUtil()
        Local nightMillis:Long = TimeTypeTest_S.millisForHourLocal(0)
        Local dayMillis:Long = TimeTypeTest_S.millisForHourLocal(12)
        Assertions_S.assertEquals(util.NIGHT, util.getNightOrDay(nightMillis))
        Assertions_S.assertEquals(util.DAY, util.getNightOrDay(dayMillis))
    End Method
    

    Method boundaries_day_for_long_based_api()
        Local util:TimeTypeUtil = New TimeTypeUtil.jinit_TimeTypeUtil()
        #jl7
        For Local h:Int = EachIn [Int(6), Int(18)]
            Local millis:Long = TimeTypeTest_S.millisForHourLocal(h)
            Assertions_S.assertFalse(util.isNight(millis))
            Assertions_S.assertEquals(util.DAY, util.getNightOrDay(millis))
        Next
    End Method
    

    Method constants_accessible_and_stable()
        Local util:TimeTypeUtil = New TimeTypeUtil.jinit_TimeTypeUtil()
        Assertions_S.assertEquals("Night", util.NIGHT)
        Assertions_S.assertEquals("Day", util.DAY)
    End Method
    

    Method getInstance_returns_same_singleton()
        Local a:TimeTypeUtil = TimeTypeUtil_S.getInstance()
        Local b:TimeTypeUtil = TimeTypeUtil_S.getInstance()
        Assertions_S.assertSame(a, b)
    End Method
End Type

Type TimeTypeTest_S
    Global jinst:TimeTypeTest_S

    Function jc:TimeTypeTest_S()
        If jinst = Null Then
            jinst = New TimeTypeTest_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function millisForHourLocal:Long(hour:Int)
        Local cal:Calendar = Calendar_S.getInstance()
        cal.set(Calendar_S.jc().HOUR_OF_DAY, hour)
        cal.set(Calendar_S.jc().MINUTE, 0)
        cal.set(Calendar_S.jc().SECOND, 0)
        cal.set(Calendar_S.jc().MILLISECOND, 0)
        Return cal.getTimeInMillis()
    End Function
End Type

Type TimeTypeTest_TestableTimeTypeUtil Extends TimeTypeUtil
    Field hour_TestableTimeTypeUtil:Int
        

        Method jinit_TimeTypeTest_TestableTimeTypeUtil:TimeTypeTest_TestableTimeTypeUtil(hour:Int)
            Self.jinit_TimeTypeUtil()
            Self.hour_TestableTimeTypeUtil = hour
            Return Self
        End Method
        

        Method getHourOfDay:Int()
            Return Self.hour_TestableTimeTypeUtil
        End Method
End Type

Type TimeTypeTest_TestableTimeTypeUtil_S
    Global jinst:TimeTypeTest_TestableTimeTypeUtil_S

    Function jc:TimeTypeTest_TestableTimeTypeUtil_S()
        If jinst = Null Then
            jinst = New TimeTypeTest_TestableTimeTypeUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

