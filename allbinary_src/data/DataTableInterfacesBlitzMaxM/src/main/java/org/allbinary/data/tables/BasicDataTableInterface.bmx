' Generated Code Do Not Modify
' package org.allbinary.data.tables
' juses

Interface BasicDataTableInterface
    Method createTable:String()
    Method dropTable:String()
End Interface

Type BasicDataTableInterface_S
    Global jinst:BasicDataTableInterface_S

    Function jc:BasicDataTableInterface_S()
        If jinst = Null Then
            jinst = New BasicDataTableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

