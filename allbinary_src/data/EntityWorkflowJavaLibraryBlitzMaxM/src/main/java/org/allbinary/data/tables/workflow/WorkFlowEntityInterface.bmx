' Generated Code Do Not Modify
' package org.allbinary.data.tables.workflow
' juses BasicDataTableInterface BasicArrayList WorkFlowInterface Exception LicensingException HashMap

Interface WorkFlowEntityInterface Extends BasicDataTableInterface
    Method get:BasicArrayList(storeName:String)
    Method get:WorkFlowInterface(name:String, storeName:String)
    Method delete_(name:String, storeName:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type WorkFlowEntityInterface_S
    Global jinst:WorkFlowEntityInterface_S

    Function jc:WorkFlowEntityInterface_S()
        If jinst = Null Then
            jinst = New WorkFlowEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

