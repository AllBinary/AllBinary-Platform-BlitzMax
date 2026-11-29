' Generated Code Do Not Modify
' package taghelpers
' juses HelperFactory HashMap PageContext LicensingException

Type InventoryHelperFactory Extends JObject
    

    Method jinit_InventoryHelperFactory:InventoryHelperFactory()
        Return Self
    End Method
End Type

Type InventoryHelperFactory_S
    Global jinst:InventoryHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:InventoryHelperFactory_S()
        If jinst = Null Then
            jinst = New InventoryHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "taghelpers.InventoryHelper"
        Self.FACTORYNAME = "taghelpers.InventoryHelperFactory"
    End Method
    

    Function getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(InventoryHelperFactory_S.jc().FACTORYNAME, InventoryHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Function
End Type

