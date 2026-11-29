' Generated Code Do Not Modify
' package org.allbinary.business.time.modified
' juses Time JLong

Type TimeLastModified Extends Time
    

    Method jinit_TimeLastModified:TimeLastModified(time_l:String)
        Self.jinit_Time(JLong_S.parseLong(time_l))
        Return Self
    End Method
    

    Method jinit_TimeLastModified:TimeLastModified(time_l:Long)
        Self.jinit_Time(time_l)
        Return Self
    End Method
End Type

Type TimeLastModified_S
    Global jinst:TimeLastModified_S

    Function jc:TimeLastModified_S()
        If jinst = Null Then
            jinst = New TimeLastModified_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

