' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type OrderHistoryRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_OrderHistoryRequestHelperFactory:OrderHistoryRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(OrderHistoryRequestHelperFactory_S.jc().FACTORYNAME, OrderHistoryRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type OrderHistoryRequestHelperFactory_S
    Global jinst:OrderHistoryRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:OrderHistoryRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New OrderHistoryRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.OrderHistoryRequestHelper"
        Self.FACTORYNAME = "OrderHistoryRequestHelperFactory"
    End Method
End Type

