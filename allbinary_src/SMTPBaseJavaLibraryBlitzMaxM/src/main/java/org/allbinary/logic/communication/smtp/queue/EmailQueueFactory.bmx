' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.queue
' juses BasicEmailQueue EmailQueueInterface

Type EmailQueueFactory Extends JObject
    

    Method jinit_EmailQueueFactory:EmailQueueFactory()
        Return Self
    End Method
End Type

Type EmailQueueFactory_S
    Global jinst:EmailQueueFactory_S
    Field emailQueueInterface_t:EmailQueueInterface

    Function jc:EmailQueueFactory_S()
        If jinst = Null Then
            jinst = New EmailQueueFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.emailQueueInterface_t = jcast_EmailQueueFactory_emailqueueinterface(BasicEmailQueue_S.getInstance())
    End Method
    

    Function getInstance:EmailQueueInterface()
        Return EmailQueueFactory_S.jc().emailQueueInterface_t
    End Function
End Type

Function jcast_EmailQueueFactory_emailqueueinterface:EmailQueueInterface(o:Object)
    Return EmailQueueInterface(o)
End Function

