' Generated Code Do Not Modify
' package org.allbinary.layer
' juses AllBinaryLayer ABHashtable Exception

Interface LayerInterfaceFactoryInterface
    Method getNextInstance:AllBinaryLayer(hashtable:ABHashtable, x:Int, y:Int, z:Int)
End Interface

Type LayerInterfaceFactoryInterface_S
    Global jinst:LayerInterfaceFactoryInterface_S

    Function jc:LayerInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New LayerInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

