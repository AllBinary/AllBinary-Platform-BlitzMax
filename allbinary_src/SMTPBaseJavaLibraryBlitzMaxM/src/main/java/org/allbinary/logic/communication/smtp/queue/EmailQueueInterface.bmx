' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.queue
' juses EmailInterface Exception

Interface EmailQueueInterface
    Method offer:Int(emailInterface_l:EmailInterface)
    Method remove:EmailInterface()
End Interface

Type EmailQueueInterface_S
    Global jinst:EmailQueueInterface_S

    Function jc:EmailQueueInterface_S()
        If jinst = Null Then
            jinst = New EmailQueueInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

