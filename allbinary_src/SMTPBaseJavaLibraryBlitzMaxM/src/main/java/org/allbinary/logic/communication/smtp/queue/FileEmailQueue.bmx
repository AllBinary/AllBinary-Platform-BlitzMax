' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.queue
' juses DomDocumentQueueInterface

Type FileEmailQueue Extends JObject
    Field domDocumentQueueInterface_FileEmailQueue_t:DomDocumentQueueInterface
    

    Method jinit_FileEmailQueue:FileEmailQueue()
        Return Self
    End Method
End Type

Type FileEmailQueue_S
    Global jinst:FileEmailQueue_S

    Function jc:FileEmailQueue_S()
        If jinst = Null Then
            jinst = New FileEmailQueue_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

