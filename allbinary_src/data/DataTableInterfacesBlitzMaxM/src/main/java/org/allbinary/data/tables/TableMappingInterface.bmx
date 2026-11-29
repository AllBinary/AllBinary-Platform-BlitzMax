' Generated Code Do Not Modify
' package org.allbinary.data.tables
' juses Exception BasicArrayList HashMap

Interface TableMappingInterface
    Method getKey:Object()
    Method toVector:BasicArrayList()
    Method toHashMap:HashMap()
End Interface

Type TableMappingInterface_S
    Global jinst:TableMappingInterface_S

    Function jc:TableMappingInterface_S()
        If jinst = Null Then
            jinst = New TableMappingInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

