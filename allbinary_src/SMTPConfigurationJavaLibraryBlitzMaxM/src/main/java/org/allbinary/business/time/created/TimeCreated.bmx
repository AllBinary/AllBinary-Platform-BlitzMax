' Generated Code Do Not Modify
' package org.allbinary.business.time.created
' juses Time JLong

Type TimeCreated Extends Time
    

    Method jinit_TimeCreated:TimeCreated(time_l:String)
        Self.jinit_Time(JLong_S.parseLong(time_l))
        Return Self
    End Method
    

    Method jinit_TimeCreated:TimeCreated(time_l:Long)
        Self.jinit_Time(time_l)
        Return Self
    End Method
End Type

Type TimeCreated_S
    Global jinst:TimeCreated_S

    Function jc:TimeCreated_S()
        If jinst = Null Then
            jinst = New TimeCreated_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

