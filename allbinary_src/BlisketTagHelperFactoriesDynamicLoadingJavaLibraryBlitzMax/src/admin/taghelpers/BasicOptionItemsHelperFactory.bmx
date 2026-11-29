' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type BasicOptionItemsHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_BasicOptionItemsHelperFactory:BasicOptionItemsHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(BasicOptionItemsHelperFactory_S.jc().FACTORYNAME, BasicOptionItemsHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type BasicOptionItemsHelperFactory_S
    Global jinst:BasicOptionItemsHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:BasicOptionItemsHelperFactory_S()
        If jinst = Null Then
            jinst = New BasicOptionItemsHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.BasicOptionItemsHelper"
        Self.FACTORYNAME = "BasicOptionItemsHelperFactory"
    End Method
End Type

