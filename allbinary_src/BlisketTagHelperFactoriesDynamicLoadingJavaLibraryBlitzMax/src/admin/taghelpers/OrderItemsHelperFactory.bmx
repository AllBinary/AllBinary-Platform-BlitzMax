' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type OrderItemsHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_OrderItemsHelperFactory:OrderItemsHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(OrderItemsHelperFactory_S.jc().FACTORYNAME, OrderItemsHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type OrderItemsHelperFactory_S
    Global jinst:OrderItemsHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:OrderItemsHelperFactory_S()
        If jinst = Null Then
            jinst = New OrderItemsHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.OrderItemsHelper"
        Self.FACTORYNAME = "OrderItemsHelperFactory"
    End Method
End Type

