' Generated Code Do Not Modify
' package org.allbinary.time
' juses Calendar

Type TimeTypeUtil Extends JObject
    Field NIGHT:String
    Field DAY:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TimeTypeUtil()
        Self.NIGHT = "Night"
        Self.DAY = "Day"
    End Method

    Method jinit_TimeTypeUtil:TimeTypeUtil()
        Self.jfields_TimeTypeUtil()
        Return Self
    End Method
    

    Method isNight:Int()
        Local hoursOfDay:Int = Self.getHourOfDay()
        Return ((hoursOfDay < 6) Or (hoursOfDay > 18))
    End Method
    

    Method getHourOfDay:Int()
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Return calendar_l.get(Calendar_S.jc().HOUR_OF_DAY)
    End Method
    

    Method getNightOrDay:String()
        Return JR.iifS(Self.isNight(), Self.NIGHT, Self.DAY)
    End Method
    

    Method getHourOfDay:Int(timeInMillis:Long)
        Local calendar_l:Calendar = Calendar_S.getInstance()
        calendar_l.setTimeInMillis(timeInMillis)
        Return calendar_l.get(Calendar_S.jc().HOUR_OF_DAY)
    End Method
    

    Method isNight:Int(timeInMillis:Long)
        Local hoursOfDay:Int = Self.getHourOfDay(timeInMillis)
        Return ((hoursOfDay < 6) Or (hoursOfDay > 18))
    End Method
    

    Method getNightOrDay:String(timeInMillis:Long)
        Return JR.iifS(Self.isNight(timeInMillis), Self.NIGHT, Self.DAY)
    End Method
End Type

Type TimeTypeUtil_S
    Global jinst:TimeTypeUtil_S
    Field instance:TimeTypeUtil

    Function jc:TimeTypeUtil_S()
        If jinst = Null Then
            jinst = New TimeTypeUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TimeTypeUtil.jinit_TimeTypeUtil()
    End Method
    

    Function getInstance:TimeTypeUtil()
        Return TimeTypeUtil_S.jc().instance
    End Function
End Type

