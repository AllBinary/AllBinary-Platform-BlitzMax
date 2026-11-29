' Generated Code Do Not Modify
' package org.allbinary.data.tables.category
' juses BasicDataTableInterface BasicArrayList HashMap

Interface CategoryEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type CategoryEntityInterface_S
    Global jinst:CategoryEntityInterface_S

    Function jc:CategoryEntityInterface_S()
        If jinst = Null Then
            jinst = New CategoryEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

