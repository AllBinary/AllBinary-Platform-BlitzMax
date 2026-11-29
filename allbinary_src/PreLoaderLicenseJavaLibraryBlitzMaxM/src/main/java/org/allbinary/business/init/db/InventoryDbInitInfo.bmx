' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses DbInitInfo

Type InventoryDbInitInfo Extends DbInitInfo
    

    Method jinit_InventoryDbInitInfo:InventoryDbInitInfo()
        Self.jinit_DbInitInfo(InventoryDbInitInfo_S.jc().INITFILE, True)
        Return Self
    End Method
    

    Method jinit_InventoryDbInitInfo:InventoryDbInitInfo(read:Int)
        Self.jinit_DbInitInfo(InventoryDbInitInfo_S.jc().INITFILE, read)
        Return Self
    End Method
End Type

Type InventoryDbInitInfo_S
    Global jinst:InventoryDbInitInfo_S
    Field INITFILE:String

    Function jc:InventoryDbInitInfo_S()
        If jinst = Null Then
            jinst = New InventoryDbInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INITFILE = "inventorydbinitdata.dat"
    End Method
End Type

