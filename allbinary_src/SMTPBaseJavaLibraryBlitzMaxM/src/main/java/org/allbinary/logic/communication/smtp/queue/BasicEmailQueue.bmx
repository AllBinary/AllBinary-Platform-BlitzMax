' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.queue
' juses BasicQueue EmailQueueInterface LogUtil EmailInterface Exception LogConfigTypes LogConfigTypeFactory Transport

Type BasicEmailQueue Extends BasicQueue Implements EmailQueueInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicEmailQueue()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicEmailQueue:BasicEmailQueue()
        Self.jinit_BasicQueue()
        Self.jfields_BasicEmailQueue()
        Return Self
    End Method
    

    Method offer:Int(emailInterface_l:EmailInterface)
        Self.offer(emailInterface_l)
        Self.post(emailInterface_l)
        Return True
    End Method
    

    Method remove(emailInterface_l:EmailInterface)
        Self.remove(emailInterface_l)
    End Method
    

    Method remove:EmailInterface()
        Return Null
    End Method
    

    Method post(emailInterface_l:EmailInterface)
        If Self.send(emailInterface_l) Then
            Self.remove(emailInterface_l)
            Self.processAllUnsent()
        End If
    End Method
    

    Method processAllUnsent()
        Local size:Int = Self.queueVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local emailInterface_l:EmailInterface = EmailInterface(Self.queueVector.get(index))
            If Self.send(emailInterface_l) Then
                Self.remove(emailInterface_l)
                Self.processAllUnsent()
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method send:Int(emailInterface_l:EmailInterface)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("Sending: " + emailInterface_l.log(), Self, "send")
            End If
            Transport_S.send(emailInterface_l.getMimeMessage())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("Email Send Debug: " + emailInterface_l.getDebugInfo(), Self, "send")
            End If
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.put("Failed Email Send Debug: " + emailInterface_l.getDebugInfo(), Self, "send", e)
            End If
            Return False
        End Try
        Return False
    End Method
End Type

Type BasicEmailQueue_S
    Global jinst:BasicEmailQueue_S
    Field instance:BasicEmailQueue
    Field basicEmailQueue_t:BasicEmailQueue

    Function jc:BasicEmailQueue_S()
        If jinst = Null Then
            jinst = New BasicEmailQueue_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicEmailQueue.jinit_BasicEmailQueue()
    End Method
    

    Function getInstance:BasicEmailQueue()
        If BasicEmailQueue_S.jc().basicEmailQueue_t = Null Then
            BasicEmailQueue_S.jc().basicEmailQueue_t = New BasicEmailQueue.jinit_BasicEmailQueue()
        End If
        Return BasicEmailQueue_S.jc().basicEmailQueue_t
    End Function
End Type

