' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.event
' juses EventObject EmailInfo UserEmailEventNameData StringMaker

Type EmailEvent Extends EventObject
    Field emailInfo_EmailEvent_t:EmailInfo
    Field userEmailEventNameData_EmailEvent_t:UserEmailEventNameData
    Field attempts_EmailEvent:Int
    

    Method jinit_EmailEvent:EmailEvent(emailEventHandler:Object, userEmailEventNameData_l:UserEmailEventNameData, emailInfo_l:EmailInfo, attempts:Int)
        Self.jinit_EventObject(emailEventHandler)
        Self.userEmailEventNameData_EmailEvent_t = userEmailEventNameData_l
        Self.emailInfo_EmailEvent_t = emailInfo_l
        Return Self
    End Method
    

    Method getEmailInfo:EmailInfo()
        Return Self.emailInfo_EmailEvent_t
    End Method
    

    Method getAttempts:Int()
        Return Self.attempts_EmailEvent
    End Method
    

    Method setAttempts(attempts:Int)
        Self.attempts_EmailEvent = attempts
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("EmailEvent Log: ~n")
        stringBuffer.append("Event Name: ")
        stringBuffer.append(Self.userEmailEventNameData_EmailEvent_t.toString())
        stringBuffer.append(Self.getEmailInfo().toString())
        stringBuffer.append("~nNumber of Attempts: ")
        stringBuffer.appendint(Self.getAttempts())
        Return stringBuffer.toString()
    End Method
End Type

Type EmailEvent_S
    Global jinst:EmailEvent_S

    Function jc:EmailEvent_S()
        If jinst = Null Then
            jinst = New EmailEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

