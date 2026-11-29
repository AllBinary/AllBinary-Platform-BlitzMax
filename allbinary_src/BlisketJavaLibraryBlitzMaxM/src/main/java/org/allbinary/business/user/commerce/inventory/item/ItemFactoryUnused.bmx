' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses Item TableMappingInterface HashMap MoneyException RequestParams HttpServletRequest Exception

Type ItemFactoryUnused Extends JObject
    

    Method jinit_ItemFactoryUnused:ItemFactoryUnused()
        Return Self
    End Method
End Type

Type ItemFactoryUnused_S
    Global jinst:ItemFactoryUnused_S

    Function jc:ItemFactoryUnused_S()
        If jinst = Null Then
            jinst = New ItemFactoryUnused_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:TableMappingInterface(hashMap_l:HashMap)
        Return TableMappingInterface(New Item.jinit_Item(hashMap_l))
    End Function
    

    Function getInstance:TableMappingInterface(request:HttpServletRequest)
        Return TableMappingInterface(New Item.jinit_Item(New RequestParams.jinit_RequestParams(request).toHashMap()))
    End Function
End Type

