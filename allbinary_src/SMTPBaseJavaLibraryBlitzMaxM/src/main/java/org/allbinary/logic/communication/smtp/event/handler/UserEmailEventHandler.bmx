' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.event.handler
' juses BasicArrayList EmailInfo UserEmailEventNameData BasicArrayListD Exception UserEmailEventListenerInterface EmailEvent

Type UserEmailEventHandler Extends JObject
    Field emailVector_UserEmailEventHandler:BasicArrayList
    Field emailInfo_UserEmailEventHandler_t:EmailInfo
    Field userEmailEventNameData_UserEmailEventHandler_t:UserEmailEventNameData
    

    Method jinit_UserEmailEventHandler:UserEmailEventHandler()
        Self.emailVector_UserEmailEventHandler = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method receiveEmailInfo(userEmailEventNameData_l:UserEmailEventNameData, emailInfo_l:EmailInfo)
        Self.userEmailEventNameData_UserEmailEventHandler_t = userEmailEventNameData_l
        Self.emailInfo_UserEmailEventHandler_t = emailInfo_l
        Self.fireEmailEvent()
    End Method
    

    Method addListener(vector:BasicArrayList)
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local userEmailEventListenerInterface_l:UserEmailEventListenerInterface = UserEmailEventListenerInterface(vector.get(index))
            Self.addListener(userEmailEventListenerInterface_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method addListener(emailEventListenerInterface:UserEmailEventListenerInterface)
        Self.emailVector_UserEmailEventHandler.add(emailEventListenerInterface)
    End Method
    

    Method removeListener(emailEventListenerInterface:UserEmailEventListenerInterface)
        Self.emailVector_UserEmailEventHandler.remove(emailEventListenerInterface)
    End Method
    

    Method fireEmailEvent()
        Local emailEvent_l:EmailEvent = New EmailEvent.jinit_EmailEvent(Self, Self.userEmailEventNameData_UserEmailEventHandler_t, Self.emailInfo_UserEmailEventHandler_t, 0)
        Local size:Int = Self.emailVector_UserEmailEventHandler.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local emailEventListenerInterface:UserEmailEventListenerInterface = UserEmailEventListenerInterface(Self.emailVector_UserEmailEventHandler.get(index))
            emailEventListenerInterface.onEmailSendRequest(emailEvent_l)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type UserEmailEventHandler_S
    Global jinst:UserEmailEventHandler_S

    Function jc:UserEmailEventHandler_S()
        If jinst = Null Then
            jinst = New UserEmailEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

