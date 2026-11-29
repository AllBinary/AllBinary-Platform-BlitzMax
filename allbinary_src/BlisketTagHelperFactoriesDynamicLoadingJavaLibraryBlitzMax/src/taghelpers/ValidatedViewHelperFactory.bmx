' Generated Code Do Not Modify
' package taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext Exception LicensingException

Type ValidatedViewHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_ValidatedViewHelperFactory:ValidatedViewHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(ValidatedViewHelperFactory_S.jc().FACTORYNAME, ValidatedViewHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type ValidatedViewHelperFactory_S
    Global jinst:ValidatedViewHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:ValidatedViewHelperFactory_S()
        If jinst = Null Then
            jinst = New ValidatedViewHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "taghelpers.ValidationViewHelper"
        Self.FACTORYNAME = "taghelpers.ValidationViewHelperFactory"
    End Method
End Type

