' Generated Code Do Not Modify
' package org.allbinary.layer
' juses LayerManagerLoggingBase

Type LayerManagerNoDebug Extends LayerManagerLoggingBase

    Method jinit_LayerManagerNoDebug:LayerManagerNoDebug()
        Self.jinit_LayerManagerLoggingBase()
        Return Self
    End Method
End Type

Type LayerManagerNoDebug_S
    Global jinst:LayerManagerNoDebug_S
    Field instance:LayerManagerNoDebug

    Function jc:LayerManagerNoDebug_S()
        If jinst = Null Then
            jinst = New LayerManagerNoDebug_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LayerManagerNoDebug.jinit_LayerManagerNoDebug()
    End Method
    

    Function getInstance:LayerManagerNoDebug()
        Return LayerManagerNoDebug_S.jc().instance
    End Function
End Type

