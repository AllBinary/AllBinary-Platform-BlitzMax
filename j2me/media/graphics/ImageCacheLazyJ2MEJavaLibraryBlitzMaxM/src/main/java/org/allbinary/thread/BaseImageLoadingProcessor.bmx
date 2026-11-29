' Generated Code Do Not Modify
' package org.allbinary.thread
' juses

Type BaseImageLoadingProcessor Extends JObject

    Method jinit_BaseImageLoadingProcessor:BaseImageLoadingProcessor()
        Return Self
    End Method
    

    Method runTask()
    End Method
End Type

Type BaseImageLoadingProcessor_S
    Global jinst:BaseImageLoadingProcessor_S
    Field instance:BaseImageLoadingProcessor

    Function jc:BaseImageLoadingProcessor_S()
        If jinst = Null Then
            jinst = New BaseImageLoadingProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BaseImageLoadingProcessor.jinit_BaseImageLoadingProcessor()
    End Method
    

    Function getInstance:BaseImageLoadingProcessor()
        Return BaseImageLoadingProcessor_S.jc().instance
    End Function
End Type

