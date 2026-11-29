' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type OrderItemsRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_OrderItemsRequestHelperFactory:OrderItemsRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(OrderItemsRequestHelperFactory_S.jc().FACTORYNAME, OrderItemsRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type OrderItemsRequestHelperFactory_S
    Global jinst:OrderItemsRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:OrderItemsRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New OrderItemsRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.OrderItemsRequestHelper"
        Self.FACTORYNAME = "OrderItemsRequestHelperFactory"
    End Method
End Type

