' Generated Code Do Not Modify
' package workflows.template.data
' juses BasicWorkFlow StoreWorkFlowInterface HashMap PageContext Exception StoreFrontData

Type BasicStoreWorkFlow Extends BasicWorkFlow Implements StoreWorkFlowInterface
    

    Method jinit_BasicStoreWorkFlow:BasicStoreWorkFlow(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicWorkFlow(propertiesHashMap, pageContext_l)
        Return Self
    End Method
    

    Method getStoreName:String()
        Return String(Self.getPropertiesHashMap().get(StoreFrontData_S.getInstance().NAME))
    End Method
End Type

Type BasicStoreWorkFlow_S
    Global jinst:BasicStoreWorkFlow_S

    Function jc:BasicStoreWorkFlow_S()
        If jinst = Null Then
            jinst = New BasicStoreWorkFlow_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

