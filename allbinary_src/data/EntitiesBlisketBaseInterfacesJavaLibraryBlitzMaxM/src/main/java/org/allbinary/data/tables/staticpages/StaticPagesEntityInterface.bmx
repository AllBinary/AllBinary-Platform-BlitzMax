' Generated Code Do Not Modify
' package org.allbinary.data.tables.staticpages
' juses BasicDataTableInterface BasicArrayList HashMap

Interface StaticPagesEntityInterface Extends BasicDataTableInterface
    Method getFile:String(store:String, keywords:String)
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type StaticPagesEntityInterface_S
    Global jinst:StaticPagesEntityInterface_S

    Function jc:StaticPagesEntityInterface_S()
        If jinst = Null Then
            jinst = New StaticPagesEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

