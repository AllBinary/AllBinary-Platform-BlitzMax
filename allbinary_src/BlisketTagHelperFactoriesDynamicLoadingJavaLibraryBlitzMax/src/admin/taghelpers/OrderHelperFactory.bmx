' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type OrderHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_OrderHelperFactory:OrderHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(OrderHelperFactory_S.jc().FACTORYNAME, OrderHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type OrderHelperFactory_S
    Global jinst:OrderHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:OrderHelperFactory_S()
        If jinst = Null Then
            jinst = New OrderHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.OrderHelper"
        Self.FACTORYNAME = "OrderHelperFactory"
    End Method
End Type

