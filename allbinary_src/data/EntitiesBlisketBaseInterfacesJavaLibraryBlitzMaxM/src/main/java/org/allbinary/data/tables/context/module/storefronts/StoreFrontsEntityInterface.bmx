' Generated Code Do Not Modify
' package org.allbinary.data.tables.context.module.storefronts
' juses BasicDataTableInterface StoreFrontInterface Exception BasicArrayList HashMap

Interface StoreFrontsEntityInterface Extends BasicDataTableInterface
    Method getStoreFrontInterface:StoreFrontInterface(name:String)
    Method getStoreFrontNames:BasicArrayList()
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type StoreFrontsEntityInterface_S
    Global jinst:StoreFrontsEntityInterface_S

    Function jc:StoreFrontsEntityInterface_S()
        If jinst = Null Then
            jinst = New StoreFrontsEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

