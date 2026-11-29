' Generated Code Do Not Modify
' package taghelpers.transform.info
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type TransformInfoRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_TransformInfoRequestHelperFactory:TransformInfoRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(TransformInfoRequestHelperFactory_S.jc().FACTORYNAME, TransformInfoRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type TransformInfoRequestHelperFactory_S
    Global jinst:TransformInfoRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:TransformInfoRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "taghelpers.transform.info.TransformInfoRequestHelper"
        Self.FACTORYNAME = "TransformInfoRequestHelperFactory"
    End Method
End Type

