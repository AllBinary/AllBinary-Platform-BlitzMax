' Generated Code Do Not Modify
' package org.allbinary.time
' juses JInteger Calendar

Type TimeUtil Extends JObject

    Method jinit_TimeUtil:TimeUtil()
        Return Self
    End Method
    

    Method setCalendar(calendar_l:Calendar, yearString:String, monthString:String, dayString:String, hourString:String)
        Local year:Int = New JInteger.jinit_JInteger(yearString).intValue()
        Local month:Int = New JInteger.jinit_JInteger(monthString).intValue()
        Local day:Int = New JInteger.jinit_JInteger(dayString).intValue()
        Local hour:Int = New JInteger.jinit_JInteger(hourString).intValue()
        calendar_l.set(year, month, day, hour, 0)
    End Method
    

    Method setCalendarWithTime(calendar_l:Calendar, yearString:String, monthString:String, dayString:String, hourString:String, minuteString:String, secondString:String)
        Local year:Int = New JInteger.jinit_JInteger(yearString).intValue()
        Local month:Int = New JInteger.jinit_JInteger(monthString).intValue()
        Local day:Int = New JInteger.jinit_JInteger(dayString).intValue()
        Local hour:Int = New JInteger.jinit_JInteger(hourString).intValue()
        Local minute:Int = New JInteger.jinit_JInteger(minuteString).intValue()
        Local second:Int = New JInteger.jinit_JInteger(secondString).intValue()
        calendar_l.set(year, month, day, hour, minute, second)
    End Method
    

    Method setExpirationCalendar(calendar_l:Calendar, yearsString:String, monthsString:String, daysString:String, hoursString:String, minutesString:String, secondsString:String)
        Local year:Int = calendar_l.get(Calendar_S.jc().YEAR) + New JInteger.jinit_JInteger(yearsString).intValue()
        Local month:Int = calendar_l.get(Calendar_S.jc().MONTH) + New JInteger.jinit_JInteger(monthsString).intValue()
        Local day:Int = calendar_l.get(Calendar_S.jc().DAY_OF_MONTH) + New JInteger.jinit_JInteger(daysString).intValue()
        Local hour:Int = calendar_l.get(Calendar_S.jc().HOUR) + New JInteger.jinit_JInteger(hoursString).intValue()
        Local minute:Int = calendar_l.get(Calendar_S.jc().MINUTE) + New JInteger.jinit_JInteger(minutesString).intValue()
        Local second:Int = calendar_l.get(Calendar_S.jc().SECOND) + New JInteger.jinit_JInteger(secondsString).intValue()
        calendar_l.set(year, month, day, hour, minute, second)
    End Method
    

    Method getTotalTime:Long(yearString:String, monthString:String, dayString:String, hourString:String, minuteString:String, secondString:String)
        Local time:Long = TimeUtil_S.jc().calendar_t.getTimeInMillis()
        Self.setExpirationCalendar(TimeUtil_S.jc().calendar_t, yearString, monthString, dayString, hourString, minuteString, secondString)
        Local timeDelta:Long = TimeUtil_S.jc().calendar_t.getTimeInMillis()
        Return (timeDelta - time)
    End Method
End Type

Type TimeUtil_S
    Global jinst:TimeUtil_S
    Field instance:TimeUtil
    Field calendar_t:Calendar

    Function jc:TimeUtil_S()
        If jinst = Null Then
            jinst = New TimeUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TimeUtil.jinit_TimeUtil()
        Self.calendar_t = Calendar_S.getInstance()
    End Method
    

    Function getInstance:TimeUtil()
        Return TimeUtil_S.jc().instance
    End Function
End Type

