' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type WorkFlowRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_WorkFlowRequestHelperFactory:WorkFlowRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(WorkFlowRequestHelperFactory_S.jc().FACTORYNAME, WorkFlowRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type WorkFlowRequestHelperFactory_S
    Global jinst:WorkFlowRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:WorkFlowRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New WorkFlowRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.WorkFlowHelper"
        Self.FACTORYNAME = "WorkFlowHelperFactory"
    End Method
End Type

