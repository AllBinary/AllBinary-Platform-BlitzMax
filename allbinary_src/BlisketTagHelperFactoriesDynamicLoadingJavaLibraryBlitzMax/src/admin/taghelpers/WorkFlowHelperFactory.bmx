' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type WorkFlowHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_WorkFlowHelperFactory:WorkFlowHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(WorkFlowHelperFactory_S.jc().FACTORYNAME, WorkFlowHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type WorkFlowHelperFactory_S
    Global jinst:WorkFlowHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:WorkFlowHelperFactory_S()
        If jinst = Null Then
            jinst = New WorkFlowHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.WorkFlowHelper"
        Self.FACTORYNAME = "WorkFlowHelperFactory"
    End Method
End Type

