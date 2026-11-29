' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface ServiceClientInformationInterfaceFactory AbeClientInformationInterface HelperFactory HashMap PageContext LicensingException

Type CustomLoaderHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_CustomLoaderHelperFactory:CustomLoaderHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Local abeClientInformation:AbeClientInformationInterface = ServiceClientInformationInterfaceFactory_S.getInstance()
        Return HelperFactory_S.getInstance(abeClientInformation, CustomLoaderHelperFactory_S.jc().FACTORYNAME, CustomLoaderHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
    

    Method getInstance:Object(abeClientInformation:AbeClientInformationInterface)
        Return HelperFactory_S.getInstance(abeClientInformation, CustomLoaderHelperFactory_S.jc().FACTORYNAME, CustomLoaderHelperFactory_S.jc().CLASSNAME)
    End Method
End Type

Type CustomLoaderHelperFactory_S
    Global jinst:CustomLoaderHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:CustomLoaderHelperFactory_S()
        If jinst = Null Then
            jinst = New CustomLoaderHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.CustomLoaderHelper"
        Self.FACTORYNAME = "CustomLoaderHelperFactory"
    End Method
End Type

