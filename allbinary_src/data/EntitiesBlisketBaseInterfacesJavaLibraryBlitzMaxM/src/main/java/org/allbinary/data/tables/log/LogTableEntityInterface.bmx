' Generated Code Do Not Modify
' package org.allbinary.data.tables.log
' juses BasicDataTableInterface BasicArrayList

Interface LogTableEntityInterface Extends BasicDataTableInterface
    Method deleteWhere(key:String, value:String)
    Method insert(values:BasicArrayList)
End Interface

Type LogTableEntityInterface_S
    Global jinst:LogTableEntityInterface_S

    Function jc:LogTableEntityInterface_S()
        If jinst = Null Then
            jinst = New LogTableEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

