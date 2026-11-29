' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type UpdateOrderHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_UpdateOrderHelperFactory:UpdateOrderHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(UpdateOrderHelperFactory_S.jc().FACTORYNAME, UpdateOrderHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type UpdateOrderHelperFactory_S
    Global jinst:UpdateOrderHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:UpdateOrderHelperFactory_S()
        If jinst = Null Then
            jinst = New UpdateOrderHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.UpdateOrderHelper"
        Self.FACTORYNAME = "UpdateOrderHelperFactory"
    End Method
End Type

