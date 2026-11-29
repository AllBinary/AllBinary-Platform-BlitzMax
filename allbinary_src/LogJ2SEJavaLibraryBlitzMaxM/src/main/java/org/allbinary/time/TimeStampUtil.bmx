' Generated Code Do Not Modify
' package org.allbinary.time
' juses SimpleDateFormat Calendar Date

Type TimeStampUtil Extends JObject
    Field simpleDataFormat_TimeStampUtil:SimpleDateFormat

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TimeStampUtil()
        Self.simpleDataFormat_TimeStampUtil = New SimpleDateFormat.jinit_SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS")
    End Method
    

    Method jinit_TimeStampUtil:TimeStampUtil()
        Self.jfields_TimeStampUtil()
        Return Self
    End Method
    

    Method getAsString:String()
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local date_l:Date = calendar_l.getTime()
        Return Self.simpleDataFormat_TimeStampUtil.format(date_l)
    End Method
End Type

Type TimeStampUtil_S
    Global jinst:TimeStampUtil_S
    Field instance:TimeStampUtil

    Function jc:TimeStampUtil_S()
        If jinst = Null Then
            jinst = New TimeStampUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TimeStampUtil.jinit_TimeStampUtil()
    End Method
    

    Function getInstance:TimeStampUtil()
        Return TimeStampUtil_S.jc().instance
    End Function
End Type

