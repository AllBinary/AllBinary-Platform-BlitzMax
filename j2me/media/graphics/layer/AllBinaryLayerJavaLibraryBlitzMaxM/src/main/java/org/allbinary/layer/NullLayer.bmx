' Generated Code Do Not Modify
' package org.allbinary.layer
' juses ABLayer Graphics

Type NullLayer Extends ABLayer
    

    Method jinit_NullLayer:NullLayer()
        Self.jinit_ABLayer(0, 0)
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
End Type

Type NullLayer_S
    Global jinst:NullLayer_S
    Field instance:NullLayer

    Function jc:NullLayer_S()
        If jinst = Null Then
            jinst = New NullLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NullLayer.jinit_NullLayer()
    End Method
    

    Function getInstance:NullLayer()
        Return NullLayer_S.jc().instance
    End Function
End Type

