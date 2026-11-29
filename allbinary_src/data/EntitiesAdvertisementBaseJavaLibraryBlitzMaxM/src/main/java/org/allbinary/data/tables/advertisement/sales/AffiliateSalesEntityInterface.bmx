' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement.sales
' juses BasicDataTableInterface BasicArrayList HashMap

Interface AffiliateSalesEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type AffiliateSalesEntityInterface_S
    Global jinst:AffiliateSalesEntityInterface_S

    Function jc:AffiliateSalesEntityInterface_S()
        If jinst = Null Then
            jinst = New AffiliateSalesEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

