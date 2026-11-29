' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses

Type ItemInfo Extends JObject
    Field type_:String[]
    Field view:String[]
    Field data:String[]
    Field creationDate:String[]
    Field lastModified:String[]
    

    Method jinit_ItemInfo:ItemInfo()
        Return Self
    End Method
End Type

Type ItemInfo_S
    Global jinst:ItemInfo_S

    Function jc:ItemInfo_S()
        If jinst = Null Then
            jinst = New ItemInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

