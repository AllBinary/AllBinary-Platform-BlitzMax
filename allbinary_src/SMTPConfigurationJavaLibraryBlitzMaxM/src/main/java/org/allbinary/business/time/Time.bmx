' Generated Code Do Not Modify
' package org.allbinary.business.time
' juses JLong

Type Time Extends JObject
    Field timeLong_Time:JLong
    

    Method jinit_Time:Time(time_l:String)
        Self.timeLong_Time = New JLong.jinit_JLong(time_l)
        Return Self
    End Method
    

    Method jinit_Time:Time(time_l:Long)
        Self.timeLong_Time = New JLong.jinit_JLong(time_l)
        Return Self
    End Method
    

    Method getLong:JLong()
        Return Self.timeLong_Time
    End Method
    

    Method getlong:Long()
        Return Self.timeLong_Time.longValue()
    End Method
    

    Method toString:String()
        Return Self.getLong().toString()
    End Method
End Type

Type Time_S
    Global jinst:Time_S

    Function jc:Time_S()
        If jinst = Null Then
            jinst = New Time_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

