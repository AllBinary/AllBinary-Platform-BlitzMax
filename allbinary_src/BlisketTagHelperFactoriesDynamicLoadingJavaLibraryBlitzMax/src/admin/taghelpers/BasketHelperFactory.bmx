' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type BasketHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_BasketHelperFactory:BasketHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(BasketHelperFactory_S.jc().FACTORYNAME, BasketHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type BasketHelperFactory_S
    Global jinst:BasketHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:BasketHelperFactory_S()
        If jinst = Null Then
            jinst = New BasketHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.BasketHelper"
        Self.FACTORYNAME = "BasketHelperFactory"
    End Method
End Type

