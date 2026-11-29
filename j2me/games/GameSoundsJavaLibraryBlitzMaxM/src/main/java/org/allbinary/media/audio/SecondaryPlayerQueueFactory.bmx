' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses PlayerQueue

Type SecondaryPlayerQueueFactory Extends JObject

    Method jinit_SecondaryPlayerQueueFactory:SecondaryPlayerQueueFactory()
        Return Self
    End Method
End Type

Type SecondaryPlayerQueueFactory_S
    Global jinst:SecondaryPlayerQueueFactory_S
    Field SINGLETON:PlayerQueue

    Function jc:SecondaryPlayerQueueFactory_S()
        If jinst = Null Then
            jinst = New SecondaryPlayerQueueFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New PlayerQueue.jinit_PlayerQueue(4)
    End Method
    

    Function getInstance:PlayerQueue()
        Return SecondaryPlayerQueueFactory_S.jc().SINGLETON
    End Function
End Type

