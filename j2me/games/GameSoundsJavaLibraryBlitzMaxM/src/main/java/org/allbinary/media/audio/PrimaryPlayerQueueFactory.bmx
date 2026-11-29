' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses PlayerQueue

Type PrimaryPlayerQueueFactory Extends JObject

    Method jinit_PrimaryPlayerQueueFactory:PrimaryPlayerQueueFactory()
        Return Self
    End Method
End Type

Type PrimaryPlayerQueueFactory_S
    Global jinst:PrimaryPlayerQueueFactory_S
    Field SINGLETON:PlayerQueue

    Function jc:PrimaryPlayerQueueFactory_S()
        If jinst = Null Then
            jinst = New PrimaryPlayerQueueFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New PlayerQueue.jinit_PlayerQueue(4)
    End Method
    

    Function getInstance:PlayerQueue()
        Return PrimaryPlayerQueueFactory_S.jc().SINGLETON
    End Function
End Type

