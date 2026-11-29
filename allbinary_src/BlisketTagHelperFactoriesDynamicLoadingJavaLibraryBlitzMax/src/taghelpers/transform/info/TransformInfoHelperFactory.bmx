' Generated Code Do Not Modify
' package taghelpers.transform.info
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type TransformInfoHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_TransformInfoHelperFactory:TransformInfoHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(TransformInfoHelperFactory_S.jc().FACTORYNAME, TransformInfoHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type TransformInfoHelperFactory_S
    Global jinst:TransformInfoHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:TransformInfoHelperFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "taghelpers.transform.info.TransformInfoHelper"
        Self.FACTORYNAME = "TransformInfoHelperFactory"
    End Method
End Type

