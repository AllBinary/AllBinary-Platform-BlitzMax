' Generated Code Do Not Modify
' package taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext Exception LicensingException

Type StoreTagWorkFlowHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_StoreTagWorkFlowHelperFactory:StoreTagWorkFlowHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(StoreTagWorkFlowHelperFactory_S.jc().FACTORYNAME, StoreTagWorkFlowHelperFactory_S.jc().CLASSNAME, propertiesHashMap, pageContext_l)
    End Method
End Type

Type StoreTagWorkFlowHelperFactory_S
    Global jinst:StoreTagWorkFlowHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:StoreTagWorkFlowHelperFactory_S()
        If jinst = Null Then
            jinst = New StoreTagWorkFlowHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "taghelpers.StoreTagWorkFlowHelper"
        Self.FACTORYNAME = "taghelpers.StoreTagWorkFlowHelperFactory"
    End Method
End Type

